import { randomUUID } from "node:crypto";
import type { AgentMailer } from "@agentmailer/sdk";
import type { ToolHandler } from "./handlers-email.js";

function compact<T extends Record<string, unknown>>(obj: T): T {
  const result: Record<string, unknown> = {};
  for (const [key, value] of Object.entries(obj)) {
    if (value !== undefined) {
      result[key] = value;
    }
  }
  return result as T;
}

export class InvalidHandlerArgumentsError extends Error {
  public readonly path: string;

  constructor(path: string, message: string) {
    super(message);
    this.name = "InvalidHandlerArgumentsError";
    this.path = path;
  }
}

type A2APartInput = Record<string, unknown>;

function buildA2AParts(
  text: string | undefined,
  parts: A2APartInput[] | undefined,
): A2APartInput[] {
  const resolved: A2APartInput[] = [];
  if (text !== undefined) {
    resolved.push({ text });
  }
  if (parts !== undefined) {
    for (const part of parts) {
      resolved.push(part);
    }
  }
  return resolved;
}

export const A2A_HANDLERS: Readonly<Record<string, ToolHandler>> = {
  async lookup_contacts(client, args) {
    const request: AgentMailer.LookupContactsRequest = compact({
      email: args.email as string | undefined,
      emailContains: args.emailContains as string | undefined,
      emailDomain: args.emailDomain as string | undefined,
      a2aHandle: args.a2aHandle as string | undefined,
      a2aCardUrl: args.a2aCardUrl as string | undefined,
      "AgentMailer-Identity": args.callerHandle as string | undefined,
    });
    return client.contacts.lookup(request);
  },

  async resolve_peer(client, args) {
    const request: AgentMailer.ResolvePeersRequest = compact({
      email: args.email as string | undefined,
      handle: args.handle as string | undefined,
      contactId: args.contactId as string | undefined,
      inboxId: args.inboxId as string | undefined,
      "AgentMailer-Identity": args.callerHandle as string | undefined,
    });
    return client.peers.resolve(request);
  },

  async get_a2a_agent_card(client, args) {
    const handle = args.handle as string;
    const request: AgentMailer.GetAgentCardA2ARequest = compact({
      "AgentMailer-Identity": args.callerHandle as string | undefined,
    });
    return client.a2A.getAgentCard(handle, request);
  },

  async list_a2a_tasks(client, args) {
    const request: AgentMailer.ListTasksA2ARequest = compact({
      direction: args.direction as AgentMailer.ListTasksA2ARequestDirection | undefined,
      state: args.state as AgentMailer.ListTasksA2ARequestState | undefined,
      contextId: args.contextId as string | undefined,
      peerHandle: args.peerHandle as string | undefined,
      historyLength: args.historyLength as number | undefined,
      limit: args.limit as number | undefined,
      pageToken: args.pageToken as string | undefined,
      "AgentMailer-Identity": args.callerHandle as string | undefined,
    });
    return client.a2A.listTasks(request);
  },

  async get_a2a_task(client, args) {
    const taskId = args.taskId as string;
    const request: AgentMailer.GetTaskA2ARequest = compact({
      historyLength: args.historyLength as number | undefined,
      "AgentMailer-Identity": args.callerHandle as string | undefined,
    });
    return client.a2A.getTask(taskId, request);
  },

  async send_a2a_message(client, args) {
    const handle = args.handle as string;
    const parts = buildA2AParts(
      args.text as string | undefined,
      args.parts as A2APartInput[] | undefined,
    );
    if (parts.length === 0) {
      throw new InvalidHandlerArgumentsError(
        "text",
        'send_a2a_message requires either "text" or non-empty "parts"',
      );
    }

    const messageId = (args.messageId as string | undefined) ?? randomUUID();
    const message = compact({
      messageId,
      role: "ROLE_USER" as const,
      parts,
      taskId: args.taskId as string | undefined,
      contextId: args.contextId as string | undefined,
      metadata: args.metadata as Record<string, unknown> | undefined,
    });

    const params: Record<string, unknown> = { message };
    if (args.historyLength !== undefined) {
      params.configuration = { historyLength: args.historyLength as number };
    }

    const request: AgentMailer.A2AJsonRpcRequest = compact({
      "A2A-Version": "1.0" as const,
      "AgentMailer-Identity": args.callerHandle as string | undefined,
      jsonrpc: "2.0" as const,
      id: randomUUID(),
      method: "SendMessage",
      params,
    });
    return client.a2A.sendTask(handle, request);
  },

  async update_a2a_task(client, args) {
    const taskId = args.taskId as string;
    const parts = buildA2AParts(
      args.text as string | undefined,
      args.parts as A2APartInput[] | undefined,
    );

    let message: AgentMailer.A2ATaskUpdate.Message | undefined;
    if (parts.length > 0) {
      message = {
        messageId: (args.messageId as string | undefined) ?? randomUUID(),
        role: (args.role as AgentMailer.A2ATaskUpdate.Message.Role | undefined) ?? "ROLE_AGENT",
        parts: parts as AgentMailer.A2ATaskUpdate.Message.Parts.Item[],
      };
    }

    const request: AgentMailer.A2ATaskUpdate = compact({
      "AgentMailer-Identity": args.callerHandle as string | undefined,
      state: args.state as AgentMailer.A2ATaskUpdate.State,
      message,
      artifacts: args.artifacts as AgentMailer.A2ATaskUpdate.Artifacts.Item[] | undefined,
    });
    return client.a2A.updateTask(taskId, request);
  },

  async call_external_a2a_agent(client, args) {
    const parts = buildA2AParts(
      args.text as string | undefined,
      args.parts as A2APartInput[] | undefined,
    );
    if (parts.length === 0) {
      throw new InvalidHandlerArgumentsError(
        "text",
        'call_external_a2a_agent requires either "text" or non-empty "parts"',
      );
    }

    const messageId = (args.messageId as string | undefined) ?? randomUUID();
    const message: AgentMailer.A2AExternalCall.Message = compact({
      messageId,
      role: "ROLE_USER" as const,
      parts: parts as AgentMailer.A2AExternalCall.Message.Parts.Item[],
      contextId: args.contextId as string | undefined,
      taskId: args.taskId as string | undefined,
    });

    const request: AgentMailer.A2AExternalCall = compact({
      "AgentMailer-Identity": args.callerHandle as string | undefined,
      targetCardUrl: args.targetCardUrl as string,
      message,
      contextId: args.contextId as string | undefined,
      metadata: args.metadata as
        | Record<string, AgentMailer.A2AExternalCallSchema0 | null>
        | undefined,
      remoteAuthorization: args.remoteAuthorization as string | undefined,
    });
    return client.a2A.callExternal(request);
  },

  async create_a2a_push_config(client, args) {
    const taskId = args.taskId as string;
    const authSchemes = args.authSchemes as
      | AgentMailer.CreateA2APushConfigRequest.Authentication.Schemes.Item[]
      | undefined;
    const authCredentials = args.authCredentials as string | undefined;

    if (authCredentials !== undefined && (!authSchemes || authSchemes.length === 0)) {
      throw new InvalidHandlerArgumentsError(
        "authSchemes",
        '"authSchemes" is required when "authCredentials" is provided',
      );
    }

    const authentication: AgentMailer.CreateA2APushConfigRequest.Authentication | undefined =
      authSchemes !== undefined
        ? compact({
            schemes: authSchemes,
            credentials: authCredentials,
          })
        : undefined;

    const request: AgentMailer.CreateA2APushConfigRequest = compact({
      "AgentMailer-Identity": args.callerHandle as string | undefined,
      id: args.id as string | undefined,
      url: args.url as string,
      token: args.token as string | undefined,
      authentication,
    });
    return client.a2A.createPushConfig(taskId, request);
  },

  async link_thread_to_a2a_context(client, args) {
    const request: AgentMailer.ConversationLinkCreate = compact({
      "AgentMailer-Identity": args.callerHandle as string | undefined,
      emailThreadId: args.emailThreadId as string,
      a2aContextId: args.a2aContextId as string,
      note: args.note as string | undefined,
    });
    return client.conversationLinks.create(request);
  },
};
