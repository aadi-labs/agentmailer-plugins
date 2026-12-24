from __future__ import annotations

import copy
from dataclasses import dataclass
from typing import TYPE_CHECKING, Any, Awaitable, Callable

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

    def run(self, *args: Any, **kwargs: Any) -> str:
        if args and isinstance(args[0], dict) and not kwargs:
            return self._sync_run(**args[0])
        return self._sync_run(**kwargs)

    async def arun(self, *args: Any, **kwargs: Any) -> str:
        if args and isinstance(args[0], dict) and not kwargs:
            return await self._async_run(**args[0])
        return await self._async_run(**kwargs)


def _make_crewai_handlers(
    toolkit: AgentMailerToolkit,
    tool_name: str,
) -> tuple[Callable[..., str], Callable[..., Awaitable[str]]]:
    def _sync_run(**kwargs: Any) -> str:
        return serialize_result(toolkit.execute(tool_name, kwargs))

    async def _async_run(**kwargs: Any) -> str:
        return serialize_result(await toolkit.aexecute(tool_name, kwargs))

    return _sync_run, _async_run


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
        _sync_run, _async_run = _make_crewai_handlers(toolkit, tool_name)

        spec: dict[str, Any] = {
            "name": tool_name,
            "description": tool_description,
            "args_schema": schema,
            "run": _sync_run,
            "arun": _async_run,
        }

        if tool_factory is not None:
            tools.append(tool_factory(spec))
        elif base_tool_cls is not None:
            def _make_run_method(fn: Callable[..., str]) -> Callable[..., str]:
                def _run(self: Any, **kwargs: Any) -> str:
                    return fn(**kwargs)

                return _run

            subclass = type(
                f"AgentMailer_{tool_name}_Tool",
                (base_tool_cls,),
                {"_run": _make_run_method(_sync_run)},
            )
            tools.append(subclass(name=tool_name, description=tool_description))
        else:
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
