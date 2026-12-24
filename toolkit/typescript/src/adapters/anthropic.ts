import type { AgentMailerToolkit } from "../toolkit.js";
import type { JsonSchemaObject } from "../types.js";
import { cloneSchemaObject } from "./_schema.js";

export interface AnthropicTool {
  readonly name: string;
  readonly description: string;
  readonly input_schema: JsonSchemaObject;
}

export interface AnthropicToolUseBlock {
  readonly type?: "tool_use";
  readonly id: string;
  readonly name: string;
  readonly input: unknown;
}

export interface AnthropicToolResultBlock {
  readonly type: "tool_result";
  readonly tool_use_id: string;
  readonly content: string;
  readonly is_error?: true;
}

export function toAnthropicTools(toolkit: AgentMailerToolkit): AnthropicTool[] {
  return toolkit.getTools().map((tool) => ({
    name: tool.name,
    description: tool.description,
    input_schema: cloneSchemaObject(tool.inputSchema),
  }));
}

export async function handleAnthropicToolUse(
  toolkit: AgentMailerToolkit,
  toolUse: AnthropicToolUseBlock,
): Promise<AnthropicToolResultBlock> {
  const result = await toolkit.execute(toolUse.name, toolUse.input);
  const content = JSON.stringify(result);

  if (!result.ok) {
    return {
      type: "tool_result",
      tool_use_id: toolUse.id,
      content,
      is_error: true,
    };
  }

  return {
    type: "tool_result",
    tool_use_id: toolUse.id,
    content,
  };
}
