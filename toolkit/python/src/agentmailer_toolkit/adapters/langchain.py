from __future__ import annotations

import copy
import json
from dataclasses import dataclass
from typing import TYPE_CHECKING, Any, Awaitable, Callable, Mapping

from ..types import ToolExecutionError, ToolExecutionResult, serialize_result
from ..validator import redact_secrets

if TYPE_CHECKING:
    from ..toolkit import AgentMailerToolkit


def _unwrap_langchain_input(tool_name: str, raw_input: Any) -> tuple[bool, Any]:
    if isinstance(raw_input, str):
        if not raw_input.strip():
            return True, {}
        try:
            return True, json.loads(raw_input)
        except json.JSONDecodeError as exc:
            detail = redact_secrets(str(exc)) or "Malformed JSON arguments"
            return (
                False,
                serialize_result(
                    ToolExecutionResult(
                        ok=False,
                        tool=tool_name,
                        error=ToolExecutionError(
                            code="invalid_arguments",
                            message=f'Invalid JSON arguments for "{tool_name}": {detail}',
                        ),
                    )
                ),
            )

    if (
        isinstance(raw_input, Mapping)
        and raw_input.get("type") == "tool_call"
        and isinstance(raw_input.get("name"), str)
        and isinstance(raw_input.get("args"), Mapping)
    ):
        return True, dict(raw_input["args"])

    return True, raw_input


@dataclass(frozen=True)
class LangChainToolWrapper:
    """Lightweight fallback wrapper compatible with LangChain `StructuredTool`."""

    name: str
    description: str
    args_schema: dict[str, Any]
    func: Callable[..., str]
    coroutine: Callable[..., Awaitable[str]]

    def invoke(self, input: Any = None, **_kwargs: Any) -> str:
        return self.func(input)

    async def ainvoke(self, input: Any = None, **_kwargs: Any) -> str:
        return await self.coroutine(input)

    def run(self, tool_input: Any = None, **kwargs: Any) -> str:
        payload = kwargs if tool_input is None and kwargs else tool_input
        return self.func(payload)

    async def arun(self, tool_input: Any = None, **kwargs: Any) -> str:
        payload = kwargs if tool_input is None and kwargs else tool_input
        return await self.coroutine(payload)

    def __call__(self, *args: Any, **kwargs: Any) -> str:
        payload = args[0] if args else kwargs
        return self.func(payload)


def _make_langchain_handlers(
    toolkit: AgentMailerToolkit,
    tool_name: str,
) -> tuple[Callable[..., str], Callable[..., Awaitable[str]]]:
    def _sync_run(raw_input: Any = None, /, **kwargs: Any) -> str:
        payload = kwargs if raw_input is None and kwargs else raw_input
        ok, value_or_json = _unwrap_langchain_input(tool_name, payload)
        if not ok:
            return value_or_json
        return serialize_result(toolkit.execute(tool_name, value_or_json))

    async def _async_run(raw_input: Any = None, /, **kwargs: Any) -> str:
        payload = kwargs if raw_input is None and kwargs else raw_input
        ok, value_or_json = _unwrap_langchain_input(tool_name, payload)
        if not ok:
            return value_or_json
        return serialize_result(await toolkit.aexecute(tool_name, value_or_json))

    return _sync_run, _async_run


def to_langchain_tools(
    toolkit: AgentMailerToolkit,
    *,
    tool_factory: Callable[[dict[str, Any]], Any] | None = None,
) -> list[Any]:
    """Build LangChain `StructuredTool` instances (requires `langchain-core>=0.3.0` for JSON Schema dict `args_schema`) or lightweight fallback wrappers."""
    structured_tool_cls: Any = None
    if tool_factory is None:
        try:
            from langchain_core.tools import StructuredTool as _StructuredTool

            structured_tool_cls = _StructuredTool
        except ImportError:
            structured_tool_cls = None

    tools: list[Any] = []
    for tool in toolkit.get_tools():
        schema = copy.deepcopy(tool.input_schema)
        _sync_run, _async_run = _make_langchain_handlers(toolkit, tool.name)

        spec: dict[str, Any] = {
            "name": tool.name,
            "description": tool.description,
            "args_schema": schema,
            "func": _sync_run,
            "coroutine": _async_run,
        }

        if tool_factory is not None:
            tools.append(tool_factory(spec))
        elif structured_tool_cls is not None:
            tools.append(structured_tool_cls(**spec))
        else:
            tools.append(
                LangChainToolWrapper(
                    name=tool.name,
                    description=tool.description,
                    args_schema=schema,
                    func=_sync_run,
                    coroutine=_async_run,
                )
            )

    return tools
