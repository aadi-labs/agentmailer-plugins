import type { AgentMailerToolkit } from "../toolkit.js";
import type { JsonSchemaObject, ToolExecutionResult } from "../types.js";
import { cloneSchemaObject, isPlainObject } from "./_schema.js";

export type MastraExecuteInput =
  | Record<string, unknown>
  | { readonly context?: Record<string, unknown> };

export interface MastraToolSpec {
  readonly id: string;
  readonly description: string;
  readonly inputSchema: JsonSchemaObject;
  readonly execute: (input?: MastraExecuteInput) => Promise<ToolExecutionResult>;
}

export interface MastraToolsOptions<TTool = MastraToolSpec> {
  /**
   * Optional `createTool` factory from `@mastra/core/tools`.
   * When omitted, returns plain Mastra-compatible tool definitions keyed by tool name.
   */
  readonly createTool?: (spec: MastraToolSpec) => TTool;
}

export function toMastraTools(
  toolkit: AgentMailerToolkit,
  options?: { readonly createTool?: undefined },
): Record<string, MastraToolSpec>;
export function toMastraTools<TTool>(
  toolkit: AgentMailerToolkit,
  options: { readonly createTool: (spec: MastraToolSpec) => TTool },
): Record<string, TTool>;
export function toMastraTools<TTool = MastraToolSpec>(
  toolkit: AgentMailerToolkit,
  options: MastraToolsOptions<TTool> = {},
): Record<string, TTool | MastraToolSpec> {
  const tools: Record<string, TTool | MastraToolSpec> = {};

  for (const tool of toolkit.getTools()) {
    const schema = cloneSchemaObject(tool.inputSchema);
    const hasContextProp = Object.prototype.hasOwnProperty.call(schema.properties, "context");

    const spec: MastraToolSpec = {
      id: tool.name,
      description: tool.description,
      inputSchema: schema,
      execute: async (input?: MastraExecuteInput): Promise<ToolExecutionResult> => {
        const args =
          !hasContextProp &&
          isPlainObject(input) &&
          Object.prototype.hasOwnProperty.call(input, "context") &&
          isPlainObject(input.context)
            ? input.context
            : input;
        return toolkit.execute(tool.name, args);
      },
    };

    tools[tool.name] = options.createTool ? options.createTool(spec) : spec;
  }

  return tools;
}
