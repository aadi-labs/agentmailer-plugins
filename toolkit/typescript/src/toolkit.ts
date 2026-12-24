import { AgentMailerClient } from "@agentmailer/sdk";
import {
  IDENTITY_SCOPED_TOOLS,
  OPTIONAL_INBOX_TOOLS,
  POD_SCOPED_TOOLS,
  REQUIRED_INBOX_TOOLS,
  THREAD_ONLY_MUTATION_TOOLS,
  TOOL_BY_NAME,
  TOOL_DEFINITIONS,
  TOOL_PRESETS,
} from "./definitions.js";
import {
  A2A_HANDLERS,
  InvalidHandlerArgumentsError,
  validateCrossFieldArguments,
} from "./handlers-a2a.js";
import { EMAIL_HANDLERS, type ToolHandler } from "./handlers-email.js";
import { redactSecrets, validateToolArguments } from "./schema-validator.js";
import type {
  AgentMailerClientLike,
  ToolExecuteOptions,
  ToolExecutionResult,
  ToolkitOptions,
  ToolkitPreset,
  ToolkitTool,
} from "./types.js";

const ALL_HANDLERS: Readonly<Record<string, ToolHandler>> = {
  ...EMAIL_HANDLERS,
  ...A2A_HANDLERS,
};

const SENSITIVE_ARG_KEYS = ["remoteAuthorization", "authCredentials", "token"] as const;

function extractCallSecrets(
  baseSecrets: readonly string[],
  resolvedArgs: Readonly<Record<string, unknown>>,
): readonly string[] {
  const extra = [...baseSecrets];
  for (const key of SENSITIVE_ARG_KEYS) {
    const val = resolvedArgs[key];
    if (typeof val === "string" && val.trim().length > 0 && !extra.includes(val)) {
      extra.push(val);
    }
  }
  return extra;
}

function isValidPreset(value: string): value is ToolkitPreset {
  return Object.prototype.hasOwnProperty.call(TOOL_PRESETS, value);
}

function extractStatusCode(error: unknown): number | undefined {
  if (typeof error === "object" && error !== null && "statusCode" in error) {
    const code = (error as { statusCode?: unknown }).statusCode;
    if (typeof code === "number" && Number.isInteger(code)) {
      return code;
    }
  }
  return undefined;
}

function extractErrorMessage(error: unknown, extraSecrets?: readonly string[]): string {
  if (error instanceof Error && error.message) {
    return redactSecrets(error.message, extraSecrets);
  }
  if (typeof error === "string" && error.length > 0) {
    return redactSecrets(error, extraSecrets);
  }
  return "Unexpected AgentMailer SDK error";
}

function verifyThreadResponseOwnership(
  response: unknown,
  expectedInboxId: string,
  expectedThreadId: string,
): boolean {
  if (response == null || typeof response !== "object" || Array.isArray(response)) {
    return false;
  }
  const record = response as Record<string, unknown>;
  if (typeof record.inboxId === "string" && record.inboxId !== expectedInboxId) {
    return false;
  }
  const thread = record.thread;
  if (thread !== undefined) {
    if (thread === null || typeof thread !== "object" || Array.isArray(thread)) {
      return false;
    }
    const threadRecord = thread as Record<string, unknown>;
    if (typeof threadRecord.inboxId === "string" && threadRecord.inboxId !== expectedInboxId) {
      return false;
    }
    return typeof threadRecord.id === "string" && threadRecord.id === expectedThreadId;
  }
  return typeof record.id === "string" && record.id === expectedThreadId;
}

export class AgentMailerToolkit {
  public readonly preset: ToolkitPreset;
  public readonly defaultInboxId?: string;
  public readonly lockInbox: boolean;
  public readonly defaultPodId?: string;
  public readonly callerHandle?: string;

  private readonly client: AgentMailerClientLike;
  private readonly enabledTools: readonly ToolkitTool[];
  private readonly enabledToolMap: ReadonlyMap<string, ToolkitTool>;
  private readonly onBeforeExternalWrite?: ToolkitOptions["onBeforeExternalWrite"];
  private readonly secretValues: readonly string[];

  constructor(options: ToolkitOptions = {}) {
    const preset = options.preset ?? "read-only";
    if (!isValidPreset(preset)) {
      throw new Error(`Unknown toolkit preset: ${String(preset)}`);
    }

    const lockInbox = options.lockInbox === true;
    const defaultInboxId = options.defaultInboxId?.trim() || undefined;
    if (lockInbox && !defaultInboxId) {
      throw new Error("lockInbox requires defaultInboxId to be configured");
    }

    const secrets: string[] = [];
    const configuredApiKey = options.apiKey?.trim();
    if (configuredApiKey) {
      secrets.push(configuredApiKey);
    }

    let client: AgentMailerClientLike;
    if (options.client) {
      client = options.client;
    } else {
      const apiKey = configuredApiKey || process.env.AGENTMAILER_API_KEY?.trim();
      if (!apiKey) {
        throw new Error(
          "AgentMailerToolkit requires options.client, options.apiKey, or AGENTMAILER_API_KEY",
        );
      }
      if (!secrets.includes(apiKey)) {
        secrets.push(apiKey);
      }
      client = new AgentMailerClient({
        apiKey,
        ...(options.baseUrl ? { baseUrl: options.baseUrl } : {}),
      });
    }

    const selected = new Set<string>(TOOL_PRESETS[preset]);
    if (options.includeTools) {
      for (const name of options.includeTools) {
        if (!TOOL_BY_NAME.has(name)) {
          throw new Error(`Unknown tool in includeTools: ${name}`);
        }
        selected.add(name);
      }
    }
    if (options.excludeTools) {
      for (const name of options.excludeTools) {
        selected.delete(name);
      }
    }

    this.preset = preset;
    this.defaultInboxId = defaultInboxId;
    this.lockInbox = lockInbox;
    this.defaultPodId = options.defaultPodId?.trim() || undefined;
    this.callerHandle = options.callerHandle?.trim() || undefined;
    this.client = client;
    this.onBeforeExternalWrite = options.onBeforeExternalWrite;
    this.secretValues = secrets;
    this.enabledTools = TOOL_DEFINITIONS.filter((tool) => selected.has(tool.name));
    this.enabledToolMap = new Map(this.enabledTools.map((tool) => [tool.name, tool]));
  }

  public getTools(): readonly ToolkitTool[] {
    return this.enabledTools;
  }

  public getTool(name: string): ToolkitTool | undefined {
    return this.enabledToolMap.get(name);
  }

  public getToolNames(): string[] {
    return this.enabledTools.map((tool) => tool.name);
  }

  public hasTool(name: string): boolean {
    return this.enabledToolMap.has(name);
  }

  public async execute(
    toolName: string,
    rawArgs?: unknown,
    options?: ToolExecuteOptions,
  ): Promise<ToolExecutionResult> {
    // Step 1: Tool lookup
    const tool = this.enabledToolMap.get(toolName);
    if (!tool) {
      return {
        ok: false,
        tool: toolName,
        error: {
          code: "tool_not_allowed",
          message: `Tool "${toolName}" is not enabled in this toolkit configuration (preset: ${this.preset}).`,
        },
      };
    }

    // Step 2: Strict schema + cross-field semantic validation (before approval hook)
    const validation = validateToolArguments(tool.inputSchema, rawArgs, {
      stripNullOptionals: options?.stripNullOptionals === true,
    });
    if (!validation.valid) {
      return {
        ok: false,
        tool: toolName,
        error: {
          code: "invalid_arguments",
          message: `Invalid arguments for "${toolName}": ${validation.issues
            .map((issue) => (issue.path ? `${issue.path}: ${issue.message}` : issue.message))
            .join("; ")}`,
          details: validation.issues,
        },
      };
    }

    const crossFieldIssues = validateCrossFieldArguments(toolName, validation.value);
    if (crossFieldIssues.length > 0) {
      return {
        ok: false,
        tool: toolName,
        error: {
          code: "invalid_arguments",
          message: `Invalid arguments for "${toolName}": ${crossFieldIssues
            .map((issue) => (issue.path ? `${issue.path}: ${issue.message}` : issue.message))
            .join("; ")}`,
          details: crossFieldIssues,
        },
      };
    }

    const resolvedArgs: Record<string, unknown> = { ...validation.value };

    // Step 3: Scope resolution & lockInbox enforcement
    if (REQUIRED_INBOX_TOOLS.has(toolName)) {
      const providedInboxId = resolvedArgs.inboxId as string | undefined;
      if (this.lockInbox && this.defaultInboxId) {
        if (providedInboxId !== undefined && providedInboxId !== this.defaultInboxId) {
          return {
            ok: false,
            tool: toolName,
            error: {
              code: "inbox_scope_violation",
              message: `Tool "${toolName}" is locked to inbox "${this.defaultInboxId}" and cannot target "${providedInboxId}".`,
            },
          };
        }
        resolvedArgs.inboxId = this.defaultInboxId;
      } else {
        const effectiveInboxId = providedInboxId ?? this.defaultInboxId;
        if (!effectiveInboxId) {
          return {
            ok: false,
            tool: toolName,
            error: {
              code: "invalid_arguments",
              message: `Tool "${toolName}" requires "inboxId" (or defaultInboxId on the toolkit).`,
              details: [{ path: "inboxId", message: 'Missing required property "inboxId"' }],
            },
          };
        }
        resolvedArgs.inboxId = effectiveInboxId;
      }
    } else if (OPTIONAL_INBOX_TOOLS.has(toolName)) {
      if (this.lockInbox && this.defaultInboxId) {
        const providedInboxId = resolvedArgs.inboxId as string | undefined;
        if (providedInboxId !== undefined && providedInboxId !== this.defaultInboxId) {
          return {
            ok: false,
            tool: toolName,
            error: {
              code: "inbox_scope_violation",
              message: `Tool "${toolName}" is locked to inbox "${this.defaultInboxId}" and cannot target "${providedInboxId}".`,
            },
          };
        }
        resolvedArgs.inboxId = this.defaultInboxId;
      }
    }

    const threadArgKey = THREAD_ONLY_MUTATION_TOOLS[toolName];
    if (threadArgKey && this.lockInbox && this.defaultInboxId) {
      const threadId = resolvedArgs[threadArgKey] as string;
      let owned = false;
      try {
        const threadResponse = await this.client.threads.get(this.defaultInboxId, threadId);
        owned = verifyThreadResponseOwnership(threadResponse, this.defaultInboxId, threadId);
      } catch {
        owned = false;
      }
      if (!owned) {
        return {
          ok: false,
          tool: toolName,
          error: {
            code: "inbox_scope_violation",
            message: `Thread "${threadId}" does not belong to locked inbox "${this.defaultInboxId}".`,
          },
        };
      }
    }

    if (POD_SCOPED_TOOLS.has(toolName) && resolvedArgs.podId === undefined && this.defaultPodId) {
      resolvedArgs.podId = this.defaultPodId;
    }

    if (
      IDENTITY_SCOPED_TOOLS.has(toolName) &&
      resolvedArgs.callerHandle === undefined &&
      this.callerHandle
    ) {
      resolvedArgs.callerHandle = this.callerHandle;
    }

    // Step 4: External-write approval hook
    const callSecrets = extractCallSecrets(this.secretValues, resolvedArgs);
    if (tool.safetyTier === "external_write" && this.onBeforeExternalWrite) {
      try {
        const decision = await this.onBeforeExternalWrite({
          toolName,
          safetyTier: "external_write",
          arguments: Object.freeze({ ...resolvedArgs }),
        });
        if (!decision || decision.approved !== true) {
          return {
            ok: false,
            tool: toolName,
            error: {
              code: "approval_denied",
              message: decision?.reason
                ? redactSecrets(decision.reason, callSecrets)
                : `External write "${toolName}" was denied by onBeforeExternalWrite.`,
            },
          };
        }
      } catch (error) {
        return {
          ok: false,
          tool: toolName,
          error: {
            code: "approval_denied",
            message: `Approval hook failed for "${toolName}": ${extractErrorMessage(
              error,
              callSecrets,
            )}`,
          },
        };
      }
    }

    // Step 5: SDK execution & safe error normalization
    const handler = ALL_HANDLERS[toolName];
    if (!handler) {
      return {
        ok: false,
        tool: toolName,
        error: {
          code: "tool_not_allowed",
          message: `No handler registered for tool "${toolName}".`,
        },
      };
    }

    try {
      const data = await handler(this.client, resolvedArgs);
      return {
        ok: true,
        tool: toolName,
        data,
      };
    } catch (error) {
      if (error instanceof InvalidHandlerArgumentsError) {
        const sanitized = redactSecrets(error.message, callSecrets);
        return {
          ok: false,
          tool: toolName,
          error: {
            code: "invalid_arguments",
            message: sanitized,
            details: [{ path: error.path, message: sanitized }],
          },
        };
      }
      const statusCode = extractStatusCode(error);
      return {
        ok: false,
        tool: toolName,
        error: {
          code: "sdk_error",
          message: extractErrorMessage(error, callSecrets),
          ...(statusCode !== undefined ? { statusCode } : {}),
        },
      };
    }
  }
}

export function createAgentMailerToolkit(options: ToolkitOptions = {}): AgentMailerToolkit {
  return new AgentMailerToolkit(options);
}
