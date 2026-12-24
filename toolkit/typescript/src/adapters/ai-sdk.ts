import type { AgentMailerToolkit } from "../toolkit.js";
import type {
  JsonSchemaObject,
  MutableJsonSchemaObject,
  ToolExecutionResult,
} from "../types.js";
import { cloneSchemaObject } from "./_schema.js";

export type { MutableJsonSchemaObject, MutableJsonSchemaProperty } from "../types.js";

export type AiSdkVersion = 4 | 5;

export type AiSdkSchemaWrapper<TSchema = unknown> = (
  schema: MutableJsonSchemaObject,
) => TSchema;

export interface AiSdkToolsOptions<TSchema = JsonSchemaObject> {
  /**
   * Target Vercel AI SDK major version:
   * - `5` (default): emits `{ description, inputSchema, execute }`
   * - `4`: emits `{ description, parameters, execute }`
   */
  readonly version?: AiSdkVersion;
  /**
   * Optional schema wrapper such as `jsonSchema` from `"ai"`.
   * When provided, every tool's JSON Schema is passed through this function.
   */
  readonly jsonSchema?: AiSdkSchemaWrapper<TSchema>;
}

export interface AiSdkV5Tool<TSchema = JsonSchemaObject> {
  readonly description: string;
  readonly inputSchema: TSchema;
  readonly execute: (args?: Record<string, unknown>) => Promise<ToolExecutionResult>;
}

export interface AiSdkV4Tool<TSchema = JsonSchemaObject> {
  readonly description: string;
  readonly parameters: TSchema;
  readonly execute: (args?: Record<string, unknown>) => Promise<ToolExecutionResult>;
}

export type AiSdkTool<TSchema = JsonSchemaObject> =
  | AiSdkV5Tool<TSchema>
  | AiSdkV4Tool<TSchema>;

export function toAiSdkTools<TSchema = JsonSchemaObject>(
  toolkit: AgentMailerToolkit,
  options?: {
    readonly version?: 5;
    readonly jsonSchema?: AiSdkSchemaWrapper<TSchema>;
  },
): Record<string, AiSdkV5Tool<TSchema>>;
export function toAiSdkTools<TSchema = JsonSchemaObject>(
  toolkit: AgentMailerToolkit,
  options: {
    readonly version: 4;
    readonly jsonSchema?: AiSdkSchemaWrapper<TSchema>;
  },
): Record<string, AiSdkV4Tool<TSchema>>;
export function toAiSdkTools<TSchema = JsonSchemaObject>(
  toolkit: AgentMailerToolkit,
  options?: AiSdkToolsOptions<TSchema>,
): Record<string, AiSdkTool<TSchema>>;
export function toAiSdkTools<TSchema = JsonSchemaObject>(
  toolkit: AgentMailerToolkit,
  options: AiSdkToolsOptions<TSchema> = {},
): Record<string, AiSdkTool<TSchema>> {
  const version = options.version ?? 5;
  if (version !== 4 && version !== 5) {
    throw new Error(`Unsupported Vercel AI SDK version: ${String(version)}. Expected 4 or 5.`);
  }

  const wrapSchema: (schema: MutableJsonSchemaObject) => TSchema = options.jsonSchema
    ? options.jsonSchema
    : (schema) => schema as unknown as TSchema;

  const tools: Record<string, AiSdkTool<TSchema>> = {};

  for (const tool of toolkit.getTools()) {
    const schema = wrapSchema(cloneSchemaObject(tool.inputSchema));
    const execute = async (args?: Record<string, unknown>): Promise<ToolExecutionResult> =>
      toolkit.execute(tool.name, args);

    if (version === 4) {
      tools[tool.name] = {
        description: tool.description,
        parameters: schema,
        execute,
      };
    } else {
      tools[tool.name] = {
        description: tool.description,
        inputSchema: schema,
        execute,
      };
    }
  }

  return tools;
}
