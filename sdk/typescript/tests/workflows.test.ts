import { describe, expect, it, vi } from "vitest";

import type { AgentMailerClient } from "../src/Client.js";
import { AgentMailerWorkflows } from "../src/workflows.js";

const inbox = {
  id: "inb_existing",
  podId: "pod_test",
  address: "triage@agentmailer.ai",
  displayName: "Triage",
  clientId: "customer-42",
  metadata: {},
  status: "active" as const,
  createdAt: "2026-08-30T00:00:00Z",
  updatedAt: "2026-08-30T00:00:00Z",
};

describe("AgentMailerWorkflows", () => {
  it("returns an existing inbox without creating a duplicate", async () => {
    const create = vi.fn();
    const client = {
      inboxes: {
        list: vi.fn().mockResolvedValue({ inboxes: [inbox] }),
        create,
      },
    } as unknown as AgentMailerClient;

    const result = await new AgentMailerWorkflows(client).ensureInbox({
      username: "triage",
      clientId: "customer-42",
    });

    expect(result).toEqual(inbox);
    expect(create).not.toHaveBeenCalled();
  });

  it("follows inbox pagination before deciding whether to create", async () => {
    const list = vi
      .fn()
      .mockResolvedValueOnce({ inboxes: [], nextPageToken: "next" })
      .mockResolvedValueOnce({ inboxes: [inbox] });
    const client = {
      inboxes: { list, create: vi.fn() },
    } as unknown as AgentMailerClient;

    await new AgentMailerWorkflows(client).ensureInbox({ username: "triage" });

    expect(list).toHaveBeenNthCalledWith(2, { limit: 100, page_token: "next" });
  });

  it("preserves the caller idempotency key when sending text", async () => {
    const send = vi.fn().mockResolvedValue({ message: { id: "msg_sent" } });
    const client = { messages: { send } } as unknown as AgentMailerClient;

    await new AgentMailerWorkflows(client).sendText({
      inboxId: "inb_sender",
      idempotencyKey: "send-welcome-42",
      to: "recipient@example.com",
      subject: "Welcome",
      text: "Hello",
    });

    expect(send).toHaveBeenCalledWith("inb_sender", {
      "Idempotency-Key": "send-welcome-42",
      body: {
        to: ["recipient@example.com"],
        subject: "Welcome",
        text: "Hello",
      },
    });
  });

  it("resolves peers with optional caller identity header", async () => {
    const resolution = { preferredChannel: "a2a" as const };
    const resolve = vi.fn().mockResolvedValue(resolution);
    const client = { peers: { resolve } } as unknown as AgentMailerClient;

    const result = await new AgentMailerWorkflows(client).resolvePeer({
      handle: "partner-bot",
      inboxId: "inb_sender",
      agentMailerIdentity: "my-bot",
    });

    expect(result).toBe(resolution);
    expect(resolve).toHaveBeenCalledWith({
      email: undefined,
      handle: "partner-bot",
      contactId: undefined,
      inboxId: "inb_sender",
      "AgentMailer-Identity": "my-bot",
    });
  });

  it("looks up contacts and returns the contact list", async () => {
    const contact = { id: "cnt_123" };
    const lookup = vi.fn().mockResolvedValue({ contacts: [contact] });
    const client = { contacts: { lookup } } as unknown as AgentMailerClient;

    const result = await new AgentMailerWorkflows(client).lookupContacts({
      emailDomain: "example.com",
      agentMailerIdentity: "my-bot",
    });

    expect(result).toEqual([contact]);
    expect(lookup).toHaveBeenCalledWith({
      email: undefined,
      emailContains: undefined,
      emailDomain: "example.com",
      a2aHandle: undefined,
      a2aCardUrl: undefined,
      "AgentMailer-Identity": "my-bot",
    });
  });
});
