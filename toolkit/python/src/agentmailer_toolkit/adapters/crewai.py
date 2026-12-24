from __future__ import annotations

import copy
from dataclasses import dataclass
from typing import TYPE_CHECKING, Any, Awaitable, Callable, Literal, Mapping, Optional, Union

from ..types import serialize_result

if TYPE_CHECKING:
    from ..toolkit import AgentMailerToolkit


@dataclass(frozen=True)
class CrewAIToolWrapper:
    """Lightweight fallback wrapper compatible with CrewAI `BaseTool`."""

    name: str
    description: str
    args_schema: dict[str, Any]
    _sync_run: Callable[..., str]
    _async_run: Callable[..., Awaitable[str]]

    def _run(self, **kwargs: Any) -> str:
        return self._sync_run(**kwargs)

    async def _arun(self, **kwargs: Any) -> str:
        return await self._async_run(**kwargs)

    def run(self, *args: Any, **kwargs: Any) -> str:
        if args and isinstance(args[0], dict) and not kwargs:
            return self._sync_run(**args[0])
        return self._sync_run(**kwargs)

    async def arun(self, *args: Any, **kwargs: Any) -> str:
        if args and isinstance(args[0], dict) and not kwargs:
            return await self._async_run(**args[0])
        return await self._async_run(**kwargs)


def _normalize_crewai_value(value: Any) -> Any:
    """Recursively convert nested Pydantic model instances into plain JSON-compatible structures."""
    if not isinstance(value, type):
        model_dump = getattr(value, "model_dump", None)
        if callable(model_dump):
            return _normalize_crewai_value(model_dump(exclude_none=True))
        if not isinstance(value, Mapping):
            legacy_dict = getattr(value, "dict", None)
            if callable(legacy_dict):
                return _normalize_crewai_value(legacy_dict(exclude_none=True))
    if isinstance(value, dict):
        return {k: _normalize_crewai_value(v) for k, v in value.items()}
    if isinstance(value, (list, tuple)):
        return [_normalize_crewai_value(item) for item in value]
    return value


def _make_crewai_handlers(
    toolkit: AgentMailerToolkit,
    tool_name: str,
    *,
    strip_null_optionals: bool = False,
) -> tuple[Callable[..., str], Callable[..., Awaitable[str]]]:
    def _sync_run(**kwargs: Any) -> str:
        normalized = _normalize_crewai_value(kwargs)
        return serialize_result(
            toolkit.execute(tool_name, normalized, strip_null_optionals=strip_null_optionals)
        )

    async def _async_run(**kwargs: Any) -> str:
        normalized = _normalize_crewai_value(kwargs)
        return serialize_result(
            await toolkit.aexecute(tool_name, normalized, strip_null_optionals=strip_null_optionals)
        )

    return _sync_run, _async_run


def _json_schema_to_python_type(
    prop: Mapping[str, Any],
    *,
    model_prefix: str,
    create_model_fn: Callable[..., Any],
    field_fn: Callable[..., Any],
    config_dict_cls: Any,
) -> Any:
    enum_values = prop.get("enum")
    if isinstance(enum_values, list) and len(enum_values) > 0:
        return Literal.__getitem__(tuple(enum_values))

    schema_type = prop.get("type")
    if isinstance(schema_type, list):
        members = [
            _json_schema_to_python_type(
                {**prop, "type": t},
                model_prefix=model_prefix,
                create_model_fn=create_model_fn,
                field_fn=field_fn,
                config_dict_cls=config_dict_cls,
            )
            for t in schema_type
            if t != "null"
        ]
        if not members:
            return type(None)
        base = members[0] if len(members) == 1 else Union[tuple(members)]
        return Optional[base] if "null" in schema_type else base

    if schema_type == "string":
        return str
    if schema_type == "integer":
        return int
    if schema_type == "number":
        return float
    if schema_type == "boolean":
        return bool
    if schema_type == "null":
        return type(None)
    if schema_type == "array":
        items = prop.get("items")
        if isinstance(items, Mapping):
            item_type = _json_schema_to_python_type(
                items,
                model_prefix=f"{model_prefix}Item",
                create_model_fn=create_model_fn,
                field_fn=field_fn,
                config_dict_cls=config_dict_cls,
            )
            return list[item_type]  # type: ignore[valid-type]
        return list[Any]
    if schema_type == "object" or "properties" in prop:
        nested_props = prop.get("properties")
        if isinstance(nested_props, Mapping):
            return _create_pydantic_model_from_schema(
                model_prefix,
                prop,
                create_model_fn=create_model_fn,
                field_fn=field_fn,
                config_dict_cls=config_dict_cls,
            )
        additional = prop.get("additionalProperties")
        if isinstance(additional, Mapping):
            val_type = _json_schema_to_python_type(
                additional,
                model_prefix=f"{model_prefix}Value",
                create_model_fn=create_model_fn,
                field_fn=field_fn,
                config_dict_cls=config_dict_cls,
            )
            return dict[str, val_type]  # type: ignore[valid-type]
        return dict[str, Any]
    return Any


def _create_pydantic_model_from_schema(
    model_name: str,
    schema: Mapping[str, Any],
    *,
    create_model_fn: Callable[..., Any],
    field_fn: Callable[..., Any],
    config_dict_cls: Any,
) -> Any:
    props: Mapping[str, Any] = schema.get("properties") or {}
    required = set(schema.get("required") or ())
    fields: dict[str, Any] = {}

    for key, raw_prop in props.items():
        prop = raw_prop if isinstance(raw_prop, Mapping) else {}
        sub_prefix = f"{model_name}_{key}"
        py_type = _json_schema_to_python_type(
            prop,
            model_prefix=sub_prefix,
            create_model_fn=create_model_fn,
            field_fn=field_fn,
            config_dict_cls=config_dict_cls,
        )

        field_kwargs: dict[str, Any] = {}
        if "description" in prop:
            field_kwargs["description"] = prop["description"]
        if "minimum" in prop:
            field_kwargs["ge"] = prop["minimum"]
        if "maximum" in prop:
            field_kwargs["le"] = prop["maximum"]
        if "minLength" in prop:
            field_kwargs["min_length"] = prop["minLength"]
        if "maxLength" in prop:
            field_kwargs["max_length"] = prop["maxLength"]

        if key in required:
            fields[key] = (py_type, field_fn(..., **field_kwargs))
        else:
            fields[key] = (Optional[py_type], field_fn(default=None, **field_kwargs))

    extra_kwargs: dict[str, Any] = {}
    if config_dict_cls is not None and schema.get("additionalProperties") is False:
        extra_kwargs["__config__"] = config_dict_cls(extra="forbid")

    return create_model_fn(model_name, **extra_kwargs, **fields)


def _build_pydantic_args_schema(tool_name: str, schema: Mapping[str, Any]) -> Any | None:
    """Lazily build a Pydantic BaseModel class for CrewAI `BaseTool.args_schema`."""
    try:
        import pydantic
    except ImportError:
        return None

    create_model_fn = getattr(pydantic, "create_model", None)
    field_fn = getattr(pydantic, "Field", None)
    if not callable(create_model_fn) or not callable(field_fn):
        return None

    config_dict_cls = getattr(pydantic, "ConfigDict", None)
    model_name = "".join(part.capitalize() for part in tool_name.split("_")) + "Input"
    return _create_pydantic_model_from_schema(
        model_name,
        schema,
        create_model_fn=create_model_fn,
        field_fn=field_fn,
        config_dict_cls=config_dict_cls,
    )


def _make_sync_method(fn: Callable[..., str]) -> Callable[..., str]:
    def _run(self: Any, **kwargs: Any) -> str:
        return fn(**kwargs)

    return _run


def _make_async_method(fn: Callable[..., Awaitable[str]]) -> Callable[..., Awaitable[str]]:
    async def _arun(self: Any, **kwargs: Any) -> str:
        return await fn(**kwargs)

    return _arun


def to_crewai_tools(
    toolkit: AgentMailerToolkit,
    *,
    tool_factory: Callable[[dict[str, Any]], Any] | None = None,
) -> list[Any]:
    """Build CrewAI `BaseTool` instances (or lightweight fallback wrappers)."""
    base_tool_cls: Any = None
    if tool_factory is None:
        try:
            from crewai.tools import BaseTool as _BaseTool

            base_tool_cls = _BaseTool
        except ImportError:
            base_tool_cls = None

    tools: list[Any] = []
    for tool in toolkit.get_tools():
        schema = copy.deepcopy(tool.input_schema)
        tool_name = tool.name
        tool_description = tool.description

        if tool_factory is not None:
            _sync_run, _async_run = _make_crewai_handlers(toolkit, tool_name)
            spec: dict[str, Any] = {
                "name": tool_name,
                "description": tool_description,
                "args_schema": schema,
                "run": _sync_run,
                "arun": _async_run,
            }
            tools.append(tool_factory(spec))
        elif base_tool_cls is not None:
            # CrewAI populates optional Pydantic args_schema defaults as None before calling _run/_arun.
            _sync_run, _async_run = _make_crewai_handlers(
                toolkit,
                tool_name,
                strip_null_optionals=True,
            )
            args_model = _build_pydantic_args_schema(tool_name, schema)
            namespace: dict[str, Any] = {
                "_run": _make_sync_method(_sync_run),
                "_arun": _make_async_method(_async_run),
            }
            if args_model is not None:
                namespace["args_schema"] = args_model

            subclass = type(
                f"AgentMailer_{tool_name}_Tool",
                (base_tool_cls,),
                namespace,
            )
            tools.append(subclass(name=tool_name, description=tool_description))
        else:
            _sync_run, _async_run = _make_crewai_handlers(toolkit, tool_name)
            tools.append(
                CrewAIToolWrapper(
                    name=tool_name,
                    description=tool_description,
                    args_schema=schema,
                    _sync_run=_sync_run,
                    _async_run=_async_run,
                )
            )

    return tools
