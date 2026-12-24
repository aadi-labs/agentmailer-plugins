import { redactSecrets } from "../schema-validator.js";
import type { AgentMailerToolkit } from "../toolkit.js";
import type { JsonSchemaObject, JsonSchemaProperty, ToolExecutionResult } from "../types.js";
import { cloneSchemaObject } from "./_schema.js";

export interface OpenAiFunctionTool {
  readonly type: "function";
  readonly function: {
    readonly name: string;
    readonly description: string;
    readonly parameters: JsonSchemaObject;
    readonly strict: boolean;
  };
}

export interface OpenAiFunctionToolsOptions {
  /**
   * When true, transforms every tool schema with `toOpenAiStrictSchema`
   * (all properties required, optional properties nullable, `additionalProperties: false`
   * on every object recursively) and sets `strict: true`. Defaults to `false`.
   */
  readonly strict?: boolean;
}

export interface OpenAiToolCall {
  readonly id: string;
  readonly type?: "function";
  readonly function: {
    readonly name: string;
    readonly arguments: string | Record<string, unknown>;
  };
}

export interface OpenAiHandleToolCallOptions {
  /**
   * Set to `true` when handling tool calls produced under OpenAI `strict: true` schemas
   * so `null` values for optional properties are stripped before strict validation.
   */
  readonly strict?: boolean;
}

export interface OpenAiToolMessage {
  readonly role: "tool";
  readonly tool_call_id: string;
  readonly content: string;
}

export interface OpenAiAgentsFunctionTool {
  readonly type: "function";
  readonly name: string;
  readonly description: string;
  readonly parameters: JsonSchemaObject;
  readonly strict: boolean;
  readonly invoke: (
    runContextOrInput?: unknown,
    maybeInput?: string | Record<string, unknown>,
  ) => Promise<string>;
}

export interface OpenAiAgentsToolSpec extends OpenAiAgentsFunctionTool {
  readonly execute: (input?: unknown) => Promise<ToolExecutionResult>;
}

export interface OpenAiAgentsToolsOptions<TTool = OpenAiAgentsFunctionTool> {
  readonly strict?: boolean;
  readonly toolFactory?: (spec: OpenAiAgentsToolSpec) => TTool;
}

function makeNullable(prop: JsonSchemaProperty): JsonSchemaProperty {
  const result: Record<string, unknown> = { ...prop };

  if (prop.type !== undefined) {
    if (Array.isArray(prop.type)) {
      result.type = prop.type.includes("null") ? [...prop.type] : [...prop.type, "null"];
    } else {
      result.type = prop.type === "null" ? "null" : [prop.type, "null"];
    }
  }

  if (prop.enum !== undefined) {
    result.enum = prop.enum.includes(null) ? [...prop.enum] : [...prop.enum, null];
  }

  return result as JsonSchemaProperty;
}

function transformStrictProperty(
  prop: JsonSchemaProperty,
  isOptional: boolean,
): JsonSchemaProperty {
  const out: Record<string, unknown> = {};

  if (prop.description !== undefined) out.description = prop.description;
  if (prop.minimum !== undefined) out.minimum = prop.minimum;
  if (prop.maximum !== undefined) out.maximum = prop.maximum;
  // OpenAI Structured Outputs (`strict: true`) forbids `minLength` / `maxLength`;
  // `AgentMailerToolkit.execute()` enforces them against the canonical schema at runtime.
  if (prop.minItems !== undefined) out.minItems = prop.minItems;
  if (prop.maxItems !== undefined) out.maxItems = prop.maxItems;
  if (prop.enum !== undefined) out.enum = [...prop.enum];

  const isObjectSchema =
    prop.type === "object" ||
    (Array.isArray(prop.type) && prop.type.includes("object")) ||
    prop.properties !== undefined;

  if (isObjectSchema) {
    out.type =
      prop.type !== undefined
        ? Array.isArray(prop.type)
          ? [...prop.type]
          : prop.type
        : "object";
    out.additionalProperties = false;

    const origProps = prop.properties ?? {};
    const origRequired = new Set(prop.required ?? []);
    const strictProps: Record<string, JsonSchemaProperty> = {};

    for (const [key, child] of Object.entries(origProps)) {
      strictProps[key] = transformStrictProperty(child, !origRequired.has(key));
    }

    out.properties = strictProps;
    out.required = Object.keys(strictProps);
  } else {
    if (prop.type !== undefined) {
      out.type = Array.isArray(prop.type) ? [...prop.type] : prop.type;
    } else if (prop.enum === undefined) {
      // Untyped `{}` schemas (e.g. A2A Part `data`) require an explicit `type`
      // under OpenAI Structured Outputs (`strict: true`).
      out.type = ["string", "number", "boolean"];
    }
    if (prop.items !== undefined) {
      out.items = transformStrictProperty(prop.items, false);
    }
  }

  const transformed = out as JsonSchemaProperty;
  return isOptional ? makeNullable(transformed) : transformed;
}

/**
 * Recursively converts a JSON Schema object into an OpenAI Structured Outputs
 * (`strict: true`) compatible schema without mutating the input:
 * - Every object schema sets `additionalProperties: false` and lists every key in `required`.
 * - Every optional property becomes nullable (and includes `null` in `enum` when present).
 * - Nested object properties and array `items` schemas are transformed recursively.
 */
export function toOpenAiStrictSchema(schema: JsonSchemaObject): JsonSchemaObject {
  return transformStrictProperty(schema, false) as JsonSchemaObject;
}

function parseJsonArgs(
  toolName: string,
  rawArgs: unknown,
): { readonly ok: true; readonly value: unknown } | { readonly ok: false; readonly result: ToolExecutionResult } {
  if (typeof rawArgs === "string") {
    try {
      return { ok: true, value: JSON.parse(rawArgs) as unknown };
    } catch (error) {
      const detail =
        error instanceof Error && error.message
          ? redactSecrets(error.message)
          : "Malformed JSON arguments";
      return {
        ok: false,
        result: {
          ok: false,
          tool: toolName,
          error: {
            code: "invalid_arguments",
            message: `Invalid JSON arguments for "${toolName}": ${detail}`,
          },
        },
      };
    }
  }
  return { ok: true, value: rawArgs };
}

export function toOpenAiFunctionTools(
  toolkit: AgentMailerToolkit,
  options: OpenAiFunctionToolsOptions = {},
): OpenAiFunctionTool[] {
  const strict = options.strict === true;

  return toolkit.getTools().map((tool) => ({
    type: "function",
    function: {
      name: tool.name,
      description: tool.description,
      parameters: strict
        ? toOpenAiStrictSchema(tool.inputSchema)
        : cloneSchemaObject(tool.inputSchema),
      strict,
    },
  }));
}

export async function handleOpenAiToolCall(
  toolkit: AgentMailerToolkit,
  call: OpenAiToolCall,
  options: OpenAiHandleToolCallOptions = {},
): Promise<OpenAiToolMessage> {
  const toolName = call.function.name;
  const parsed = parseJsonArgs(toolName, call.function.arguments);
  if (!parsed.ok) {
    return {
      role: "tool",
      tool_call_id: call.id,
      content: JSON.stringify(parsed.result),
    };
  }

  const result = await toolkit.execute(toolName, parsed.value, {
    stripNullOptionals: options.strict === true,
  });

  return {
    role: "tool",
    tool_call_id: call.id,
    content: JSON.stringify(result),
  };
}

export function toOpenAiAgentsTools(
  toolkit: AgentMailerToolkit,
  options?: { readonly strict?: boolean; readonly toolFactory?: undefined },
): OpenAiAgentsFunctionTool[];
export function toOpenAiAgentsTools<TTool>(
  toolkit: AgentMailerToolkit,
  options: {
    readonly strict?: boolean;
    readonly toolFactory: (spec: OpenAiAgentsToolSpec) => TTool;
  },
): TTool[];
export function toOpenAiAgentsTools<TTool = OpenAiAgentsFunctionTool>(
  toolkit: AgentMailerToolkit,
  options: OpenAiAgentsToolsOptions<TTool> = {},
): (TTool | OpenAiAgentsFunctionTool)[] {
  const strict = options.strict === true;

  return toolkit.getTools().map((tool) => {
    const parameters = strict
      ? toOpenAiStrictSchema(tool.inputSchema)
      : cloneSchemaObject(tool.inputSchema);

    const execute = async (input?: unknown): Promise<ToolExecutionResult> => {
      const parsed = parseJsonArgs(tool.name, input);
      if (!parsed.ok) {
        return parsed.result;
      }
      return toolkit.execute(tool.name, parsed.value, {
        stripNullOptionals: strict,
      });
    };

    const invoke = async (...callArgs: unknown[]): Promise<string> => {
      const rawInput = callArgs.length >= 2 ? callArgs[1] : callArgs[0];
      const result = await execute(rawInput);
      return JSON.stringify(result);
    };

    if (options.toolFactory) {
      return options.toolFactory({
        type: "function",
        name: tool.name,
        description: tool.description,
        parameters,
        strict,
        execute,
        invoke,
      });
    }

    return {
      type: "function",
      name: tool.name,
      description: tool.description,
      parameters,
      strict,
      invoke,
    };
  });
}
