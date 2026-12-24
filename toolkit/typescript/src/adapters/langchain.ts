import { redactSecrets } from "../schema-validator.js";
import type { AgentMailerToolkit } from "../toolkit.js";
import type { JsonSchemaObject } from "../types.js";
import { cloneSchemaObject, isPlainObject } from "./_schema.js";

export interface LangChainCompatibleTool {
  readonly name: string;
  readonly description: string;
  readonly schema: JsonSchemaObject;
  readonly invoke: (input?: Record<string, unknown> | string) => Promise<string>;
  readonly call: (input?: Record<string, unknown> | string) => Promise<string>;
}

export interface LangChainToolSpec {
  readonly name: string;
  readonly description: string;
  readonly schema: JsonSchemaObject;
  readonly func: (input?: Record<string, unknown> | string) => Promise<string>;
}

export interface LangChainToolsOptions<TTool = LangChainCompatibleTool> {
  /**
   * Optional factory to wrap each tool spec into a LangChain `DynamicStructuredTool`
   * or `tool(...)` instance from `@langchain/core/tools`.
   */
  readonly toolFactory?: (spec: LangChainToolSpec) => TTool;
}

function unwrapLangChainInput(
  toolName: string,
  input: unknown,
): { readonly ok: true; readonly value: unknown } | { readonly ok: false; readonly serialized: string } {
  if (typeof input === "string") {
    try {
      return { ok: true, value: JSON.parse(input) as unknown };
    } catch (error) {
      const detail =
        error instanceof Error && error.message
          ? redactSecrets(error.message)
          : "Malformed JSON arguments";
      return {
        ok: false,
        serialized: JSON.stringify({
          ok: false,
          tool: toolName,
          error: {
            code: "invalid_arguments",
            message: `Invalid JSON arguments for "${toolName}": ${detail}`,
          },
        }),
      };
    }
  }

  if (
    isPlainObject(input) &&
    input.type === "tool_call" &&
    typeof input.name === "string" &&
    isPlainObject(input.args)
  ) {
    return { ok: true, value: input.args };
  }

  return { ok: true, value: input };
}

export function toLangChainTools(
  toolkit: AgentMailerToolkit,
  options?: { readonly toolFactory?: undefined },
): LangChainCompatibleTool[];
export function toLangChainTools<TTool>(
  toolkit: AgentMailerToolkit,
  options: { readonly toolFactory: (spec: LangChainToolSpec) => TTool },
): TTool[];
export function toLangChainTools<TTool = LangChainCompatibleTool>(
  toolkit: AgentMailerToolkit,
  options: LangChainToolsOptions<TTool> = {},
): (TTool | LangChainCompatibleTool)[] {
  return toolkit.getTools().map((tool) => {
    const schema = cloneSchemaObject(tool.inputSchema);
    const run = async (input?: Record<string, unknown> | string): Promise<string> => {
      const unwrapped = unwrapLangChainInput(tool.name, input);
      if (!unwrapped.ok) {
        return unwrapped.serialized;
      }
      const result = await toolkit.execute(tool.name, unwrapped.value);
      return JSON.stringify(result);
    };

    if (options.toolFactory) {
      return options.toolFactory({
        name: tool.name,
        description: tool.description,
        schema,
        func: run,
      });
    }

    return {
      name: tool.name,
      description: tool.description,
      schema,
      invoke: run,
      call: run,
    };
  });
}
