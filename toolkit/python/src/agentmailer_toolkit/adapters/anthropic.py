from __future__ import annotations

import copy
from typing import TYPE_CHECKING, Any, Mapping

from ..types import serialize_result

if TYPE_CHECKING:
    from ..toolkit import AgentMailerToolkit


def _extract_tool_use_fields(tool_use: Any) -> tuple[str, str, Any]:
    if isinstance(tool_use, Mapping):
        return str(tool_use["id"]), str(tool_use["name"]), tool_use.get("input")
    return str(tool_use.id), str(tool_use.name), getattr(tool_use, "input", None)


def to_anthropic_tools(toolkit: AgentMailerToolkit) -> list[dict[str, Any]]:
    """Build Anthropic Messages API `tools` definitions from an `AgentMailerToolkit`."""
    return [
        {
            "name": tool.name,
            "description": tool.description,
            "input_schema": copy.deepcopy(tool.input_schema),
        }
        for tool in toolkit.get_tools()
    ]


def handle_anthropic_tool_use(
    toolkit: AgentMailerToolkit,
    tool_use: Any,
) -> dict[str, Any]:
    """Synchronously execute an Anthropic `tool_use` block and return a `tool_result` block."""
    tool_use_id, tool_name, raw_input = _extract_tool_use_fields(tool_use)
    result = toolkit.execute(tool_name, raw_input)
    block: dict[str, Any] = {
        "type": "tool_result",
        "tool_use_id": tool_use_id,
        "content": serialize_result(result),
    }
    if not result.ok:
        block["is_error"] = True
    return block


async def ahandle_anthropic_tool_use(
    toolkit: AgentMailerToolkit,
    tool_use: Any,
) -> dict[str, Any]:
    """Asynchronously execute an Anthropic `tool_use` block and return a `tool_result` block."""
    tool_use_id, tool_name, raw_input = _extract_tool_use_fields(tool_use)
    result = await toolkit.aexecute(tool_name, raw_input)
    block: dict[str, Any] = {
        "type": "tool_result",
        "tool_use_id": tool_use_id,
        "content": serialize_result(result),
    }
    if not result.ok:
        block["is_error"] = True
    return block
