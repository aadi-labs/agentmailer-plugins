from __future__ import annotations

import copy
from dataclasses import dataclass
from typing import TYPE_CHECKING, Any, Awaitable, Callable

from ..types import serialize_result

if TYPE_CHECKING:
    from ..toolkit import AgentMailerToolkit


@dataclass(frozen=True)
class PydanticAIToolWrapper:
    """Lightweight fallback wrapper compatible with PydanticAI `Tool`."""

    name: str
    description: str
    parameters_json_schema: dict[str, Any]
    function: Callable[..., Awaitable[str]]
    sync_function: Callable[..., str]

    def invoke(self, arguments: dict[str, Any] | None = None) -> str:
        return self.sync_function(**(arguments or {}))

    async def ainvoke(self, arguments: dict[str, Any] | None = None) -> str:
        return await self.function(**(arguments or {}))

    async def __call__(self, **kwargs: Any) -> str:
        return await self.function(**kwargs)


def _make_pydantic_ai_handlers(
    toolkit: AgentMailerToolkit,
    tool_name: str,
    tool_description: str,
) -> tuple[Callable[..., Awaitable[str]], Callable[..., str]]:
    async def _async_fn(**kwargs: Any) -> str:
        return serialize_result(await toolkit.aexecute(tool_name, kwargs))

    _async_fn.__name__ = tool_name
    _async_fn.__doc__ = tool_description

    def _sync_fn(**kwargs: Any) -> str:
        return serialize_result(toolkit.execute(tool_name, kwargs))

    _sync_fn.__name__ = tool_name
    _sync_fn.__doc__ = tool_description

    return _async_fn, _sync_fn


def to_pydantic_ai_tools(
    toolkit: AgentMailerToolkit,
    *,
    tool_factory: Callable[[dict[str, Any]], Any] | None = None,
) -> list[Any]:
    """Build PydanticAI `Tool` instances (or lightweight fallback wrappers)."""
    pydantic_tool_cls: Any = None
    if tool_factory is None:
        try:
            from pydantic_ai import Tool as _Tool

            pydantic_tool_cls = _Tool
        except ImportError:
            pydantic_tool_cls = None

    tools: list[Any] = []
    for tool in toolkit.get_tools():
        schema = copy.deepcopy(tool.input_schema)
        tool_name = tool.name
        tool_description = tool.description
        _async_fn, _sync_fn = _make_pydantic_ai_handlers(toolkit, tool_name, tool_description)

        spec: dict[str, Any] = {
            "name": tool_name,
            "description": tool_description,
            "parameters_json_schema": schema,
            "function": _async_fn,
            "sync_function": _sync_fn,
        }

        if tool_factory is not None:
            tools.append(tool_factory(spec))
        elif pydantic_tool_cls is not None:
            if hasattr(pydantic_tool_cls, "from_schema") and callable(pydantic_tool_cls.from_schema):
                tools.append(
                    pydantic_tool_cls.from_schema(
                        function=_async_fn,
                        name=tool_name,
                        description=tool_description,
                        json_schema=schema,
                    )
                )
            else:
                tools.append(
                    pydantic_tool_cls(
                        _async_fn,
                        name=tool_name,
                        description=tool_description,
                        takes_ctx=False,
                    )
                )
        else:
            tools.append(
                PydanticAIToolWrapper(
                    name=tool_name,
                    description=tool_description,
                    parameters_json_schema=schema,
                    function=_async_fn,
                    sync_function=_sync_fn,
                )
            )

    return tools
