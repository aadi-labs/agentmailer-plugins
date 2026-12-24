import { randomUUID } from "node:crypto";
import type { AgentMailer } from "@agentmailer/sdk";
import type { AgentMailerClientLike } from "./types.js";

export function compact<T extends Record<string, unknown>>(obj: T): T {
  const result: Record<string, unknown> = {};
  for (const [key, value] of Object.entries(obj)) {
    if (value !== undefined) {
      result[key] = value;
    }
  }
  return result as T;
}

const ISO_8601_RE =
  /^(\d{4})-(\d{2})-(\d{2})(?:[Tt ](\d{2}):(\d{2})(?::(\d{2})(?:\.(\d{1,9}))?)?(?:[Zz]|([+-])(\d{2}):?(\d{2}))?)?$/;

export function isValidIsoTimestamp(value: string): boolean {
  const trimmed = value.trim();
  const match = ISO_8601_RE.exec(trimmed);
  if (!match) {
    return false;
  }

  const year = Number(match[1]);
  const month = Number(match[2]);
  const day = Number(match[3]);
  if (month < 1 || month > 12 || day < 1 || day > 31) {
    return false;
  }

  const checkDate = new Date(Date.UTC(year, month - 1, day));
  if (
    checkDate.getUTCFullYear() !== year ||
    checkDate.getUTCMonth() !== month - 1 ||
    checkDate.getUTCDate() !== day
  ) {
    return false;
  }

  if (match[4] !== undefined) {
    const hour = Number(match[4]);
    const minute = Number(match[5]);
    const second = match[6] !== undefined ? Number(match[6]) : 0;
    if (hour > 23 || minute > 59 || second > 59) {
      return false;
    }
    if (match[8] !== undefined) {
      const tzHour = Number(match[9]);
      const tzMinute = Number(match[10]);
      if (tzHour > 23 || tzMinute > 59) {
        return false;
      }
    }
  }

  return true;
}

export type ToolHandler = (
  client: AgentMailerClientLike,
  args: Record<string, unknown>,
) => Promise<unknown>;

export const EMAIL_HANDLERS: Readonly<Record<string, ToolHandler>> = {
  async list_inboxes(client, args) {
    const request: AgentMailer.ListInboxesRequest = compact({
      limit: args.limit as number | undefined,
      page_token: args.pageToken as string | undefined,
    });
    return client.inboxes.list(request);
  },

  async list_threads(client, args) {
    const inboxId = args.inboxId as string;
    const request: AgentMailer.ListThreadsRequest = compact({
      limit: args.limit as number | undefined,
      page_token: args.pageToken as string | undefined,
      label: args.label as string | undefined,
      query: args.query as string | undefined,
      before: args.before as string | undefined,
      after: args.after as string | undefined,
      direction: args.direction as AgentMailer.ListThreadsRequestDirection | undefined,
      unread_only: args.unreadOnly as boolean | undefined,
      starred_only: args.starredOnly as boolean | undefined,
      include_archived: args.includeArchived as boolean | undefined,
    });
    return client.threads.list(inboxId, request);
  },

  async get_thread(client, args) {
    return client.threads.get(args.inboxId as string, args.threadId as string);
  },

  async list_messages(client, args) {
    const inboxId = args.inboxId as string;
    const request: AgentMailer.ListMessagesRequest = compact({
      limit: args.limit as number | undefined,
      page_token: args.pageToken as string | undefined,
      thread_id: args.threadId as string | undefined,
      label: args.label as string | undefined,
      query: args.query as string | undefined,
      before: args.before as string | undefined,
      after: args.after as string | undefined,
      direction: args.direction as AgentMailer.ListMessagesRequestDirection | undefined,
      unread_only: args.unreadOnly as boolean | undefined,
      starred_only: args.starredOnly as boolean | undefined,
      include_archived: args.includeArchived as boolean | undefined,
    });
    return client.messages.list(inboxId, request);
  },

  async get_message(client, args) {
    return client.messages.get(args.inboxId as string, args.messageId as string);
  },

  async list_smart_labels(client, args) {
    const request: AgentMailer.ListSmartLabelsRequest = compact({
      podId: args.podId as string | undefined,
      inboxId: args.inboxId as string | undefined,
      enabled: args.enabled as boolean | undefined,
    });
    return client.smartLabels.list(request);
  },

  async get_deliverability_summary(client, args) {
    const request: AgentMailer.SummaryDeliverabilityRequest = compact({
      podId: args.podId as string | undefined,
      inboxId: args.inboxId as string | undefined,
      range: args.range as AgentMailer.SummaryDeliverabilityRequestRange | undefined,
    });
    return client.deliverability.summary(request);
  },

  async list_suppressions(client, args) {
    const request: AgentMailer.ListSuppressionsRequest = compact({
      reason: args.reason as AgentMailer.ListSuppressionsRequestReason | undefined,
      query: args.query as string | undefined,
      limit: args.limit as number | undefined,
      cursor: args.cursor as string | undefined,
    });
    return client.suppressions.list(request);
  },

  async create_draft(client, args) {
    const inboxId = args.inboxId as string;
    const request: AgentMailer.DraftCreate = compact({
      to: args.to as string[] | undefined,
      cc: args.cc as string[] | undefined,
      bcc: args.bcc as string[] | undefined,
      replyTo: args.replyTo as string[] | undefined,
      subject: args.subject as string | undefined,
      text: args.text as string | undefined,
      html: args.html as string | undefined,
      headers: args.headers as Record<string, string> | undefined,
      replyToMessageId: args.replyToMessageId as string | undefined,
      forwardMessageId: args.forwardMessageId as string | undefined,
      sendAt: args.sendAt as string | undefined,
    });
    return client.drafts.create(inboxId, request);
  },

  async update_draft(client, args) {
    const inboxId = args.inboxId as string;
    const draftId = args.draftId as string;
    const request: AgentMailer.DraftUpdate = compact({
      to: args.to as string[] | undefined,
      cc: args.cc as string[] | undefined,
      bcc: args.bcc as string[] | undefined,
      replyTo: args.replyTo as string[] | undefined,
      subject: args.subject as string | undefined,
      text: args.text as string | undefined,
      html: args.html as string | undefined,
      headers: args.headers as Record<string, string> | undefined,
      replyToMessageId: args.replyToMessageId as string | undefined,
      forwardMessageId: args.forwardMessageId as string | undefined,
      sendAt: args.sendAt as string | undefined,
      expectedVersion: args.expectedVersion as number | undefined,
    });
    return client.drafts.update(inboxId, draftId, request);
  },

  async update_thread_state(client, args) {
    const inboxId = args.inboxId as string;
    const threadId = args.threadId as string;
    const request: AgentMailer.ThreadStateUpdate = compact({
      isRead: args.isRead as boolean | undefined,
      isStarred: args.isStarred as boolean | undefined,
      archived: args.archived as boolean | undefined,
    });
    return client.threads.updateState(inboxId, threadId, request);
  },

  async update_thread_labels(client, args) {
    const threadId = args.threadId as string;
    const request: AgentMailer.LabelMutation = compact({
      add: args.add as string[] | undefined,
      remove: args.remove as string[] | undefined,
    });
    return client.labels.updateThread(threadId, request);
  },

  async send_email(client, args) {
    const inboxId = args.inboxId as string;
    const idempotencyKey = (args.idempotencyKey as string | undefined) ?? randomUUID();
    const body: AgentMailer.MessageCompose = compact({
      to: args.to as string[],
      cc: args.cc as string[] | undefined,
      bcc: args.bcc as string[] | undefined,
      replyTo: args.replyTo as string[] | undefined,
      subject: args.subject as string | undefined,
      text: args.text as string | undefined,
      html: args.html as string | undefined,
      headers: args.headers as Record<string, string> | undefined,
      includeSignature: args.includeSignature as boolean | undefined,
    });
    const request: AgentMailer.SendMessagesRequest = {
      "Idempotency-Key": idempotencyKey,
      body,
    };
    return client.messages.send(inboxId, request);
  },

  async reply_to_message(client, args) {
    const inboxId = args.inboxId as string;
    const messageId = args.messageId as string;
    const idempotencyKey = (args.idempotencyKey as string | undefined) ?? randomUUID();
    const body: AgentMailer.ReplyCompose = compact({
      to: args.to as string[] | undefined,
      cc: args.cc as string[] | undefined,
      bcc: args.bcc as string[] | undefined,
      replyTo: args.replyTo as string[] | undefined,
      subject: args.subject as string | undefined,
      text: args.text as string | undefined,
      html: args.html as string | undefined,
      headers: args.headers as Record<string, string> | undefined,
      includeSignature: args.includeSignature as boolean | undefined,
    });
    const request: AgentMailer.ReplyMessagesRequest = {
      "Idempotency-Key": idempotencyKey,
      body,
    };
    return client.messages.reply(inboxId, messageId, request);
  },

  async forward_message(client, args) {
    const inboxId = args.inboxId as string;
    const messageId = args.messageId as string;
    const idempotencyKey = (args.idempotencyKey as string | undefined) ?? randomUUID();
    const body: AgentMailer.MessageCompose = compact({
      to: args.to as string[],
      cc: args.cc as string[] | undefined,
      bcc: args.bcc as string[] | undefined,
      replyTo: args.replyTo as string[] | undefined,
      subject: args.subject as string | undefined,
      text: args.text as string | undefined,
      html: args.html as string | undefined,
      headers: args.headers as Record<string, string> | undefined,
      includeSignature: args.includeSignature as boolean | undefined,
    });
    const request: AgentMailer.ForwardMessagesRequest = {
      "Idempotency-Key": idempotencyKey,
      body,
    };
    return client.messages.forward(inboxId, messageId, request);
  },

  async send_draft(client, args) {
    const inboxId = args.inboxId as string;
    const draftId = args.draftId as string;
    const idempotencyKey = (args.idempotencyKey as string | undefined) ?? randomUUID();
    const request: AgentMailer.DraftSend = compact({
      "Idempotency-Key": idempotencyKey,
      expectedVersion: args.expectedVersion as number | undefined,
    });
    return client.drafts.send(inboxId, draftId, request);
  },

  async preview_smart_label(client, args) {
    const request: AgentMailer.PreviewSmartLabelRequest = compact({
      prompt: args.prompt as string,
      minConfidence: args.minConfidence as number | undefined,
      podId: args.podId as string | undefined,
      inboxId: args.inboxId as string | undefined,
      limit: args.limit as number | undefined,
    });
    return client.smartLabels.preview(request);
  },

  async create_suppression(client, args) {
    const request: AgentMailer.CreateSuppressionRequest = compact({
      email: args.email as string,
      reason: args.reason as AgentMailer.CreateSuppressionRequest.Reason | undefined,
      note: args.note as string | undefined,
    });
    return client.suppressions.create(request);
  },
};
