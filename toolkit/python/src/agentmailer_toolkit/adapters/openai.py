from __future__ import annotations

import copy
import json
from dataclasses import dataclass
from typing import TYPE_CHECKING, Any, Awaitable, Callable, Mapping

from ..types import ToolExecutionError, ToolExecutionResult, serialize_result
from ..validator import redact_secrets

if TYPE_CHECKING:
    from ..toolkit import AgentMailerToolkit


def _make_nullable(prop: dict[str, Any]) -> dict[str, Any]:
    result = dict(prop)

    if "type" in prop:
        prop_type = prop["type"]
        if isinstance(prop_type, list):
            result["type"] = list(prop_type) if "null" in prop_type else [*prop_type, "null"]
        else:
            result["type"] = "null" if prop_type == "null" else [prop_type, "null"]

    if "enum" in prop:
        enum_vals = list(prop["enum"])
        if None not in enum_vals:
            enum_vals.append(None)
        result["enum"] = enum_vals

    return result


def _transform_strict_property(prop: Mapping[str, Any], is_optional: bool) -> dict[str, Any]:
    out: dict[str, Any] = {}

    if "description" in prop:
        out["description"] = prop["description"]
    if "minimum" in prop:
        out["minimum"] = prop["minimum"]
    if "maximum" in prop:
        out["maximum"] = prop["maximum"]
    # OpenAI Structured Outputs (`strict=True`) forbids `minLength` and `maxLength`;
    # `AgentMailerToolkit.execute()` enforces them against the canonical schema at runtime.
    if "minItems" in prop:
        out["minItems"] = prop["minItems"]
    if "maxItems" in prop:
        out["maxItems"] = prop["maxItems"]
    if "enum" in prop:
        out["enum"] = list(prop["enum"])

    prop_type = prop.get("type")
    is_object_schema = (
        prop_type == "object"
        or (isinstance(prop_type, list) and "object" in prop_type)
        or "properties" in prop
    )

    if is_object_schema:
        out["type"] = list(prop_type) if isinstance(prop_type, list) else (prop_type or "object")
        out["additionalProperties"] = False

        orig_props: Mapping[str, Any] = prop.get("properties") or {}
        orig_required = set(prop.get("required") or ())
        strict_props: dict[str, Any] = {}
        for key, child in orig_props.items():
            strict_props[key] = _transform_strict_property(child, key not in orig_required)

        out["properties"] = strict_props
        out["required"] = list(strict_props.keys())
    else:
        if prop_type is not None:
            out["type"] = list(prop_type) if isinstance(prop_type, list) else prop_type
        elif "enum" not in prop:
            # Untyped `{}` schemas (e.g., A2A Part `data`) require an explicit `type`
            # under OpenAI Structured Outputs (`strict=True`).
            out["type"] = ["string", "number", "boolean"]
        if "items" in prop and isinstance(prop["items"], Mapping):
            out["items"] = _transform_strict_property(prop["items"], False)

    return _make_nullable(out) if is_optional else out


def to_openai_strict_schema(schema: Mapping[str, Any]) -> dict[str, Any]:
    """Recursively convert a JSON Schema object into an OpenAI `strict=True` compatible schema."""
    return _transform_strict_property(schema, False)


def _extract_tool_call_fields(tool_call: Any) -> tuple[str, str, Any]:
    if isinstance(tool_call, Mapping):
        call_id = str(tool_call["id"])
        fn = tool_call["function"]
        name = str(fn["name"])
        raw_args = fn.get("arguments")
        return call_id, name, raw_args
    call_id = str(tool_call.id)
    fn = tool_call.function
    return call_id, str(fn.name), fn.arguments


def _parse_json_args(tool_name: str, raw_args: Any) -> tuple[bool, Any]:
    if isinstance(raw_args, str):
        if not raw_args.strip():
            return True, {}
        try:
            return True, json.loads(raw_args)
        except json.JSONDecodeError as exc:
            detail = redact_secrets(str(exc)) or "Malformed JSON arguments"
            return (
                False,
                ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="invalid_arguments",
                        message=f'Invalid JSON arguments for "{tool_name}": {detail}',
                    ),
                ),
            )
    return True, raw_args


def to_openai_tools(
    toolkit: AgentMailerToolkit,
    *,
    strict: bool = False,
) -> list[dict[str, Any]]:
    """Build OpenAI Chat Completions `tools` definitions from an `AgentMailerToolkit`."""
    return [
        {
            "type": "function",
            "function": {
                "name": tool.name,
                "description": tool.description,
                "parameters": (
                    to_openai_strict_schema(tool.input_schema)
                    if strict
                    else copy.deepcopy(tool.input_schema)
                ),
                "strict": strict,
            },
        }
        for tool in toolkit.get_tools()
    ]


def handle_openai_tool_call(
    toolkit: AgentMailerToolkit,
    tool_call: Any,
    *,
    strict: bool = False,
) -> dict[str, Any]:
    """Synchronously execute an OpenAI tool call and format the `role: tool` message."""
    call_id, tool_name, raw_args = _extract_tool_call_fields(tool_call)
    parsed_ok, parsed_or_error = _parse_json_args(tool_name, raw_args)
    if not parsed_ok:
        return {
            "role": "tool",
            "tool_call_id": call_id,
            "content": serialize_result(parsed_or_error),
        }

    result = toolkit.execute(tool_name, parsed_or_error, strip_null_optionals=strict)
    return {
        "role": "tool",
        "tool_call_id": call_id,
        "content": serialize_result(result),
    }


async def ahandle_openai_tool_call(
    toolkit: AgentMailerToolkit,
    tool_call: Any,
    *,
    strict: bool = False,
) -> dict[str, Any]:
    """Asynchronously execute an OpenAI tool call and format the `role: tool` message."""
    call_id, tool_name, raw_args = _extract_tool_call_fields(tool_call)
    parsed_ok, parsed_or_error = _parse_json_args(tool_name, raw_args)
    if not parsed_ok:
        return {
            "role": "tool",
            "tool_call_id": call_id,
            "content": serialize_result(parsed_or_error),
        }

    result = await toolkit.aexecute(tool_name, parsed_or_error, strip_null_optionals=strict)
    return {
        "role": "tool",
        "tool_call_id": call_id,
        "content": serialize_result(result),
    }


@dataclass(frozen=True)
class OpenAIAgentsTool:
    """Lightweight fallback wrapper compatible with OpenAI Agents SDK `FunctionTool`."""

    name: str
    description: str
    params_json_schema: dict[str, Any]
    strict_json_schema: bool
    on_invoke_tool: Callable[[Any, str], Awaitable[str]]
    _sync_invoke: Callable[[Any], str]

    def invoke(self, arguments: Any = None) -> str:
        return self._sync_invoke(arguments)

    async def ainvoke(self, arguments: Any = None) -> str:
        raw = (
            arguments
            if isinstance(arguments, str)
            else json.dumps({} if arguments is None else arguments)
        )
        return await self.on_invoke_tool(None, raw)


def _make_openai_agents_handlers(
    toolkit: AgentMailerToolkit,
    tool_name: str,
    strict: bool,
) -> tuple[Callable[[Any, str], Awaitable[str]], Callable[[Any], str]]:
    async def _on_invoke(_ctx: Any, args_json: str) -> str:
        parsed_ok, parsed_or_error = _parse_json_args(tool_name, args_json)
        if not parsed_ok:
            return serialize_result(parsed_or_error)
        result = await toolkit.aexecute(tool_name, parsed_or_error, strip_null_optionals=strict)
        return serialize_result(result)

    def _sync_invoke(raw_input: Any = None) -> str:
        parsed_ok, parsed_or_error = _parse_json_args(tool_name, raw_input)
        if not parsed_ok:
            return serialize_result(parsed_or_error)
        result = toolkit.execute(tool_name, parsed_or_error, strip_null_optionals=strict)
        return serialize_result(result)

    return _on_invoke, _sync_invoke


def to_openai_agents_tools(
    toolkit: AgentMailerToolkit,
    *,
    strict: bool = False,
    tool_factory: Callable[[dict[str, Any]], Any] | None = None,
) -> list[Any]:
    """Build OpenAI Agents SDK `FunctionTool` instances (or lightweight fallback wrappers)."""
    sdk_function_tool: Any = None
    if tool_factory is None:
        try:
            from agents import FunctionTool as _FunctionTool

            sdk_function_tool = _FunctionTool
        except ImportError:
            sdk_function_tool = None

    tools: list[Any] = []
    for tool in toolkit.get_tools():
        schema = (
            to_openai_strict_schema(tool.input_schema)
            if strict
            else copy.deepcopy(tool.input_schema)
        )
        _on_invoke, _sync_invoke = _make_openai_agents_handlers(toolkit, tool.name, strict)

        spec: dict[str, Any] = {
            "name": tool.name,
            "description": tool.description,
            "params_json_schema": schema,
            "on_invoke_tool": _on_invoke,
            "strict_json_schema": strict,
        }

        if tool_factory is not None:
            tools.append(tool_factory(spec))
        elif sdk_function_tool is not None:
            tools.append(sdk_function_tool(**spec))
        else:
            tools.append(
                OpenAIAgentsTool(
                    name=tool.name,
                    description=tool.description,
                    params_json_schema=schema,
                    strict_json_schema=strict,
                    on_invoke_tool=_on_invoke,
                    _sync_invoke=_sync_invoke,
                )
            )

    return tools
