import type { AgentMailer } from "@agentmailer/sdk";

export type ToolkitPreset = "read-only" | "draft-first" | "email" | "a2a" | "full";

export type ToolSafetyTier = "read" | "private_write" | "external_write";

export type ToolErrorCode =
  | "tool_not_allowed"
  | "invalid_arguments"
  | "inbox_scope_violation"
  | "approval_denied"
  | "sdk_error";

export type JsonSchemaType =
  | "string"
  | "number"
  | "integer"
  | "boolean"
  | "array"
  | "object"
  | "null";

export interface JsonSchemaProperty {
  type?: JsonSchemaType | readonly JsonSchemaType[];
  description?: string;
  enum?: readonly (string | number | boolean | null)[];
  minimum?: number;
  maximum?: number;
  minLength?: number;
  maxLength?: number;
  minItems?: number;
  maxItems?: number;
  items?: JsonSchemaProperty;
  properties?: Readonly<Record<string, JsonSchemaProperty>>;
  required?: readonly string[];
  additionalProperties?: boolean | JsonSchemaProperty;
}

export interface JsonSchemaObject extends JsonSchemaProperty {
  type: "object";
  additionalProperties: boolean;
  properties: Readonly<Record<string, JsonSchemaProperty>>;
  required?: readonly string[];
}

export interface MutableJsonSchemaProperty {
  type?: JsonSchemaType | JsonSchemaType[];
  description?: string;
  enum?: (string | number | boolean | null)[];
  minimum?: number;
  maximum?: number;
  minLength?: number;
  maxLength?: number;
  minItems?: number;
  maxItems?: number;
  items?: MutableJsonSchemaProperty;
  properties?: Record<string, MutableJsonSchemaProperty>;
  required?: string[];
  additionalProperties?: boolean | MutableJsonSchemaProperty;
}

export interface MutableJsonSchemaObject extends MutableJsonSchemaProperty {
  type: "object";
  additionalProperties: boolean;
  properties: Record<string, MutableJsonSchemaProperty>;
  required?: string[];
}

export interface ToolkitTool {
  readonly name: string;
  readonly description: string;
  readonly safetyTier: ToolSafetyTier;
  readonly presets: readonly ToolkitPreset[];
  readonly inputSchema: JsonSchemaObject;
}

export interface ValidationIssue {
  readonly path: string;
  readonly message: string;
}

export interface ValidateArgumentsOptions {
  readonly stripNullOptionals?: boolean;
}

export type ValidationResult =
  | { readonly valid: true; readonly value: Record<string, unknown> }
  | { readonly valid: false; readonly issues: readonly ValidationIssue[] };

export interface ApprovalDecision {
  readonly approved: boolean;
  readonly reason?: string;
}

export interface ExternalWriteApprovalRequest {
  readonly toolName: string;
  readonly safetyTier: "external_write";
  readonly arguments: Readonly<Record<string, unknown>>;
}

export interface ToolExecutionError {
  readonly code: ToolErrorCode;
  readonly message: string;
  readonly statusCode?: number;
  readonly details?: readonly ValidationIssue[];
}

export type ToolExecutionResult<T = unknown> =
  | {
      readonly ok: true;
      readonly tool: string;
      readonly data: T;
    }
  | {
      readonly ok: false;
      readonly tool: string;
      readonly error: ToolExecutionError;
    };

export interface ToolExecuteOptions {
  readonly stripNullOptionals?: boolean;
}

/**
 * Minimal structural interface satisfied by `@agentmailer/sdk`'s `AgentMailerClient`
 * as well as test doubles. Every method signature matches the generated SDK verbatim.
 */
export interface AgentMailerClientLike {
  readonly inboxes: {
    list(request?: AgentMailer.ListInboxesRequest): Promise<unknown>;
  };
  readonly threads: {
    list(inboxId: string, request?: AgentMailer.ListThreadsRequest): Promise<unknown>;
    get(inboxId: string, threadId: string): Promise<unknown>;
    updateState(
      inboxId: string,
      threadId: string,
      request?: AgentMailer.ThreadStateUpdate,
    ): Promise<unknown>;
  };
  readonly messages: {
    list(inboxId: string, request?: AgentMailer.ListMessagesRequest): Promise<unknown>;
    get(inboxId: string, messageId: string): Promise<unknown>;
    send(inboxId: string, request: AgentMailer.SendMessagesRequest): Promise<unknown>;
    reply(
      inboxId: string,
      messageId: string,
      request: AgentMailer.ReplyMessagesRequest,
    ): Promise<unknown>;
    forward(
      inboxId: string,
      messageId: string,
      request: AgentMailer.ForwardMessagesRequest,
    ): Promise<unknown>;
  };
  readonly drafts: {
    create(inboxId: string, request?: AgentMailer.DraftCreate): Promise<unknown>;
    update(
      inboxId: string,
      draftId: string,
      request?: AgentMailer.DraftUpdate,
    ): Promise<unknown>;
    send(
      inboxId: string,
      draftId: string,
      request: AgentMailer.DraftSend,
    ): Promise<unknown>;
  };
  readonly labels: {
    updateThread(
      threadId: string,
      request: AgentMailer.LabelMutation,
    ): Promise<unknown>;
  };
  readonly smartLabels: {
    list(request?: AgentMailer.ListSmartLabelsRequest): Promise<unknown>;
    preview(request: AgentMailer.PreviewSmartLabelRequest): Promise<unknown>;
  };
  readonly deliverability: {
    summary(request?: AgentMailer.SummaryDeliverabilityRequest): Promise<unknown>;
  };
  readonly suppressions: {
    list(request?: AgentMailer.ListSuppressionsRequest): Promise<unknown>;
    create(request: AgentMailer.CreateSuppressionRequest): Promise<unknown>;
  };
  readonly contacts: {
    lookup(request?: AgentMailer.LookupContactsRequest): Promise<unknown>;
  };
  readonly peers: {
    resolve(request?: AgentMailer.ResolvePeersRequest): Promise<unknown>;
  };
  readonly a2A: {
    getAgentCard(
      handle: string,
      request?: AgentMailer.GetAgentCardA2ARequest,
    ): Promise<unknown>;
    listTasks(request?: AgentMailer.ListTasksA2ARequest): Promise<unknown>;
    getTask(
      taskId: string,
      request?: AgentMailer.GetTaskA2ARequest,
    ): Promise<unknown>;
    sendTask(
      handle: string,
      request: AgentMailer.A2AJsonRpcRequest,
    ): Promise<unknown>;
    updateTask(
      taskId: string,
      request: AgentMailer.A2ATaskUpdate,
    ): Promise<unknown>;
    callExternal(request: AgentMailer.A2AExternalCall): Promise<unknown>;
    createPushConfig(
      taskId: string,
      request: AgentMailer.CreateA2APushConfigRequest,
    ): Promise<unknown>;
  };
  readonly conversationLinks: {
    create(request: AgentMailer.ConversationLinkCreate): Promise<unknown>;
  };
}

export interface ToolkitOptions {
  readonly client?: AgentMailerClientLike;
  readonly apiKey?: string;
  readonly baseUrl?: string;
  readonly preset?: ToolkitPreset;
  readonly includeTools?: readonly string[];
  readonly excludeTools?: readonly string[];
  readonly defaultInboxId?: string;
  readonly lockInbox?: boolean;
  readonly defaultPodId?: string;
  readonly callerHandle?: string;
  readonly onBeforeExternalWrite?: (
    request: ExternalWriteApprovalRequest,
  ) => ApprovalDecision | Promise<ApprovalDecision>;
}
