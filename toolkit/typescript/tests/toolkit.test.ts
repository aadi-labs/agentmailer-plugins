import { readFileSync } from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { describe, expect, it, vi } from "vitest";
import { AgentMailerClient } from "@agentmailer/sdk";
import {
  AgentMailerToolkit,
  createAgentMailerToolkit,
  redactSecrets,
  TOOL_DEFINITIONS,
  TOOL_PRESETS,
  validateToolArguments,
  type AgentMailerClientLike,
  type ExternalWriteApprovalRequest,
  type JsonSchemaObject,
} from "../src/index.js";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const MANIFEST_PATH = path.resolve(__dirname, "../../tool-manifest.json");

const UUID_V4_RE =
  /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;

function createMockClient() {
  const client = {
    inboxes: {
      list: vi.fn(async () => ({ inboxes: [{ id: "inb_1" }] })),
    },
    threads: {
      list: vi.fn(async () => ({ threads: [{ id: "thr_1" }] })),
      get: vi.fn(async (_inboxId: string, threadId: string) => ({
        thread: { id: threadId, subject: "Hello", participants: [], messageCount: 1, lastMessageAt: "2026-01-01T00:00:00Z" },
        messages: [],
      })),
      updateState: vi.fn(async () => ({ updated: true })),
    },
    messages: {
      list: vi.fn(async () => ({ messages: [{ id: "msg_1" }] })),
      get: vi.fn(async () => ({ message: { id: "msg_1" } })),
      send: vi.fn(async () => ({ messageId: "msg_sent_1" })),
      reply: vi.fn(async () => ({ messageId: "msg_reply_1" })),
      forward: vi.fn(async () => ({ messageId: "msg_fwd_1" })),
    },
    drafts: {
      create: vi.fn(async () => ({ draft: { id: "drf_1" } })),
      update: vi.fn(async () => ({ draft: { id: "drf_1", version: 2 } })),
      send: vi.fn(async () => ({ messageId: "msg_from_draft_1" })),
    },
    labels: {
      updateThread: vi.fn(async () => ({ threadId: "thr_1", labels: ["vip"] })),
    },
    smartLabels: {
      list: vi.fn(async () => ({ smartLabels: [] })),
      preview: vi.fn(async () => ({ samples: [] })),
    },
    deliverability: {
      summary: vi.fn(async () => ({ healthStatus: "healthy" })),
    },
    suppressions: {
      list: vi.fn(async () => ({ suppressions: [] })),
      create: vi.fn(async () => ({ suppression: { id: "sup_1" } })),
    },
    contacts: {
      lookup: vi.fn(async () => ({ contacts: [] })),
    },
    peers: {
      resolve: vi.fn(async () => ({ reachability: "a2a" })),
    },
    a2A: {
      getAgentCard: vi.fn(async () => ({ name: "Peer Agent", skills: [] })),
      listTasks: vi.fn(async () => ({ tasks: [] })),
      getTask: vi.fn(async () => ({ task: { id: "tsk_1" } })),
      sendTask: vi.fn(async () => ({ jsonrpc: "2.0", result: { id: "tsk_1" } })),
      updateTask: vi.fn(async () => ({ task: { id: "tsk_1", state: "TASK_STATE_COMPLETED" } })),
      callExternal: vi.fn(async () => ({ task: { id: "tsk_ext_1" } })),
      createPushConfig: vi.fn(async () => ({ pushConfig: { id: "pc_1" } })),
    },
    conversationLinks: {
      create: vi.fn(async () => ({ link: { id: "lnk_1" } })),
    },
  };
  return client satisfies AgentMailerClientLike;
}

describe("AgentMailerToolkit core", () => {
  it("keeps real AgentMailerClient assignable to AgentMailerClientLike", () => {
    const check = (client: AgentMailerClient): AgentMailerClientLike => client;
    expect(typeof check).toBe("function");
  });

  describe("1. Preset membership, includeTools/excludeTools, and tool_not_allowed", () => {
    it("defaults to read-only (13 tools) and exposes exact preset counts", () => {
      const client = createMockClient();
      const defaultToolkit = createAgentMailerToolkit({ client });
      expect(defaultToolkit.getTools()).toHaveLength(13);
      expect(defaultToolkit.getToolNames()).toEqual([...TOOL_PRESETS["read-only"]]);

      expect(new AgentMailerToolkit({ client, preset: "read-only" }).getTools()).toHaveLength(13);
      expect(new AgentMailerToolkit({ client, preset: "draft-first" }).getTools()).toHaveLength(17);
      expect(new AgentMailerToolkit({ client, preset: "email" }).getTools()).toHaveLength(23);
      expect(new AgentMailerToolkit({ client, preset: "a2a" }).getTools()).toHaveLength(11);
      expect(new AgentMailerToolkit({ client, preset: "full" }).getTools()).toHaveLength(28);
    });

    it("supports includeTools and excludeTools on top of a preset", () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "read-only",
        includeTools: ["create_draft"],
        excludeTools: ["list_suppressions"],
      });
      const names = toolkit.getToolNames();
      expect(names).toHaveLength(13);
      expect(names).toContain("create_draft");
      expect(names).not.toContain("list_suppressions");
    });

    it("rejects unknown or preset-disallowed tools with tool_not_allowed", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({ client, preset: "read-only" });

      const disallowed = await toolkit.execute("send_email", {
        inboxId: "inb_1",
        to: ["user@example.com"],
      });
      expect(disallowed.ok).toBe(false);
      if (!disallowed.ok) {
        expect(disallowed.error.code).toBe("tool_not_allowed");
      }

      const unknown = await toolkit.execute("delete_inbox", { inboxId: "inb_1" });
      expect(unknown.ok).toBe(false);
      if (!unknown.ok) {
        expect(unknown.error.code).toBe("tool_not_allowed");
      }
      expect(client.messages.send).not.toHaveBeenCalled();
    });

    it("throws on invalid constructor options", () => {
      const client = createMockClient();
      expect(() => createAgentMailerToolkit({ client, lockInbox: true })).toThrow(
        /defaultInboxId/i,
      );
      expect(() =>
        createAgentMailerToolkit({ client, includeTools: ["nonexistent_tool"] }),
      ).toThrow(/nonexistent_tool/);
      expect(() => createAgentMailerToolkit({ apiKey: "" })).toThrow(/client|apiKey/i);
    });
  });

  describe("2. Manifest parity with toolkit/tool-manifest.json", () => {
    it("matches TOOL_DEFINITIONS and TOOL_PRESETS 100% with toolkit/tool-manifest.json", () => {
      const manifest = JSON.parse(readFileSync(MANIFEST_PATH, "utf8")) as {
        schemaVersion: string;
        presets: Record<string, string[]>;
        tools: Array<{
          name: string;
          description: string;
          safetyTier: string;
          presets: string[];
          inputSchema: JsonSchemaObject;
        }>;
      };

      expect(manifest.tools).toHaveLength(28);
      expect(TOOL_DEFINITIONS).toHaveLength(28);
      expect(TOOL_PRESETS).toEqual(manifest.presets);

      const exported = TOOL_DEFINITIONS.map((tool) => ({
        name: tool.name,
        description: tool.description,
        safetyTier: tool.safetyTier,
        presets: [...tool.presets],
        inputSchema: tool.inputSchema,
      }));
      expect(exported).toEqual(manifest.tools);
    });
  });

  describe("3. Strict JSON Schema validator", () => {
    const schema: JsonSchemaObject = {
      type: "object",
      additionalProperties: false,
      properties: {
        email: { type: "string", minLength: 1 },
        limit: { type: "integer", minimum: 1, maximum: 50 },
        minConfidence: { type: "number", minimum: 0, maximum: 1 },
        direction: { type: "string", enum: ["inbound", "outbound"] },
        tags: { type: "array", minItems: 1, items: { type: "string" } },
        note: { type: "string" },
      },
      required: ["email"],
    };

    it("rejects unknown properties, missing required keys, wrong types/enums/bounds", () => {
      expect(validateToolArguments(schema, {}).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", extra: 1 }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "" }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", limit: 1.5 }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", limit: 0 }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", limit: 51 }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", minConfidence: 1.2 }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", direction: "sideways" }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", tags: [] }).valid).toBe(false);
      expect(validateToolArguments(schema, { email: "a@b.com", tags: [123] }).valid).toBe(false);
    });

    it("rejects null optionals by default and strips them only when stripNullOptionals is true", () => {
      const withoutStrip = validateToolArguments(schema, {
        email: "a@b.com",
        note: null,
        limit: null,
      });
      expect(withoutStrip.valid).toBe(false);

      const withStrip = validateToolArguments(
        schema,
        { email: "a@b.com", note: null, limit: null },
        { stripNullOptionals: true },
      );
      expect(withStrip.valid).toBe(true);
      if (withStrip.valid) {
        expect(withStrip.value).toEqual({ email: "a@b.com" });
        expect("note" in withStrip.value).toBe(false);
        expect("limit" in withStrip.value).toBe(false);
      }

      // Required null field must still fail even when stripNullOptionals is true
      const requiredNull = validateToolArguments(
        schema,
        { email: null },
        { stripNullOptionals: true },
      );
      expect(requiredNull.valid).toBe(false);
    });
  });

  describe("4. lockInbox enforcement across required, optional, and thread-only tools", () => {
    it("injects defaultInboxId on required-inbox tools and rejects differing inboxId", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_locked",
        lockInbox: true,
      });

      const ok = await toolkit.execute("list_threads", { limit: 10 });
      expect(ok.ok).toBe(true);
      expect(client.threads.list).toHaveBeenCalledWith("inb_locked", { limit: 10 });

      const blocked = await toolkit.execute("list_threads", { inboxId: "inb_other" });
      expect(blocked.ok).toBe(false);
      if (!blocked.ok) {
        expect(blocked.error.code).toBe("inbox_scope_violation");
      }
      expect(client.threads.list).toHaveBeenCalledTimes(1);
    });

    it("pins defaultInboxId on all 4 optional-inbox tools and rejects overrides", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_locked",
        lockInbox: true,
      });

      await expect(toolkit.execute("list_smart_labels", {})).resolves.toMatchObject({ ok: true });
      expect(client.smartLabels.list).toHaveBeenCalledWith({ inboxId: "inb_locked" });

      await expect(
        toolkit.execute("preview_smart_label", { prompt: "Invoices" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.smartLabels.preview).toHaveBeenCalledWith({
        prompt: "Invoices",
        inboxId: "inb_locked",
      });

      await expect(
        toolkit.execute("get_deliverability_summary", { range: "7d" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.deliverability.summary).toHaveBeenCalledWith({
        range: "7d",
        inboxId: "inb_locked",
      });

      await expect(
        toolkit.execute("resolve_peer", { email: "peer@example.com" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.peers.resolve).toHaveBeenCalledWith({
        email: "peer@example.com",
        inboxId: "inb_locked",
      });

      for (const [toolName, args] of [
        ["list_smart_labels", { inboxId: "inb_other" }],
        ["preview_smart_label", { prompt: "Invoices", inboxId: "inb_other" }],
        ["get_deliverability_summary", { inboxId: "inb_other" }],
        ["resolve_peer", { email: "peer@example.com", inboxId: "inb_other" }],
      ] as const) {
        const res = await toolkit.execute(toolName, args);
        expect(res.ok).toBe(false);
        if (!res.ok) {
          expect(res.error.code).toBe("inbox_scope_violation");
        }
      }
    });

    it("verifies thread ownership via threads.get on update_thread_labels and link_thread_to_a2a_context", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_locked",
        lockInbox: true,
      });

      // Owned thread succeeds
      const labelOk = await toolkit.execute("update_thread_labels", {
        threadId: "thr_owned",
        add: ["vip"],
      });
      expect(labelOk.ok).toBe(true);
      expect(client.threads.get).toHaveBeenCalledWith("inb_locked", "thr_owned");
      expect(client.labels.updateThread).toHaveBeenCalledWith("thr_owned", { add: ["vip"] });

      const linkOk = await toolkit.execute("link_thread_to_a2a_context", {
        emailThreadId: "thr_owned",
        a2aContextId: "ctx_1",
      });
      expect(linkOk.ok).toBe(true);
      expect(client.threads.get).toHaveBeenCalledWith("inb_locked", "thr_owned");
      expect(client.conversationLinks.create).toHaveBeenCalledWith({
        emailThreadId: "thr_owned",
        a2aContextId: "ctx_1",
      });

      // Foreign thread (threads.get throws 404) fails with inbox_scope_violation
      client.threads.get.mockRejectedValueOnce(new Error("404 not found"));
      const labelBlocked = await toolkit.execute("update_thread_labels", {
        threadId: "thr_foreign",
        add: ["vip"],
      });
      expect(labelBlocked.ok).toBe(false);
      if (!labelBlocked.ok) {
        expect(labelBlocked.error.code).toBe("inbox_scope_violation");
      }
      expect(client.labels.updateThread).toHaveBeenCalledTimes(1);

      // Foreign thread (mismatched inboxId on returned thread) fails with inbox_scope_violation
      client.threads.get.mockResolvedValueOnce({
        thread: {
          id: "thr_foreign_2",
          inboxId: "inb_other",
          subject: "Other",
          participants: [],
          messageCount: 1,
          lastMessageAt: "2026-01-01T00:00:00Z",
        },
        messages: [],
      } as never);
      const linkBlocked = await toolkit.execute("link_thread_to_a2a_context", {
        emailThreadId: "thr_foreign_2",
        a2aContextId: "ctx_2",
      });
      expect(linkBlocked.ok).toBe(false);
      if (!linkBlocked.ok) {
        expect(linkBlocked.error.code).toBe("inbox_scope_violation");
      }
      expect(client.conversationLinks.create).toHaveBeenCalledTimes(1);
    });
  });

  describe("5. send_a2a_message locked to SendMessage", () => {
    it("always sends method SendMessage, jsonrpc 2.0, A2A-Version 1.0, role ROLE_USER and rejects raw method/params", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "a2a",
        callerHandle: "sender-bot",
      });

      const rejected = await toolkit.execute("send_a2a_message", {
        handle: "peer-bot",
        text: "hi",
        method: "CancelTask",
        params: { id: "tsk_1" },
      });
      expect(rejected.ok).toBe(false);
      if (!rejected.ok) {
        expect(rejected.error.code).toBe("invalid_arguments");
      }

      const res = await toolkit.execute("send_a2a_message", {
        handle: "peer-bot",
        text: "Please review PR #42",
        historyLength: 5,
      });
      expect(res.ok).toBe(true);
      expect(client.a2A.sendTask).toHaveBeenCalledTimes(1);
      const [handle, payload] = client.a2A.sendTask.mock.calls[0] as unknown as [
        string,
        Record<string, unknown>,
      ];
      expect(handle).toBe("peer-bot");
      expect(payload["A2A-Version"]).toBe("1.0");
      expect(payload["AgentMailer-Identity"]).toBe("sender-bot");
      expect(payload.jsonrpc).toBe("2.0");
      expect(payload.method).toBe("SendMessage");
      expect(typeof payload.id).toBe("string");
      const params = payload.params as Record<string, unknown>;
      const msg = params.message as Record<string, unknown>;
      expect(msg.role).toBe("ROLE_USER");
      expect(msg.messageId).toMatch(UUID_V4_RE);
      expect(msg.parts).toEqual([{ text: "Please review PR #42" }]);
      expect(params.configuration).toEqual({ historyLength: 5 });
    });
  });

  describe("6. Auto-UUID idempotencyKey and messageId (preserving caller-supplied values)", () => {
    it("auto-generates UUIDv4 idempotencyKey and preserves caller-supplied values", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_1",
      });

      await toolkit.execute("send_email", { to: ["a@example.com"], subject: "S", text: "Hi" });
      expect((client.messages.send.mock.calls[0] as unknown[])[1]).toMatchObject({
        "Idempotency-Key": expect.stringMatching(UUID_V4_RE),
      });

      await toolkit.execute("send_email", {
        to: ["a@example.com"],
        subject: "S",
        text: "Hi",
        idempotencyKey: "custom-idem-1",
      });
      expect((client.messages.send.mock.calls[1] as unknown[])[1]).toMatchObject({
        "Idempotency-Key": "custom-idem-1",
      });

      await toolkit.execute("reply_to_message", { messageId: "msg_1", text: "Reply" });
      expect((client.messages.reply.mock.calls[0] as unknown[])[2]).toMatchObject({
        "Idempotency-Key": expect.stringMatching(UUID_V4_RE),
      });

      await toolkit.execute("forward_message", { messageId: "msg_1", to: ["b@example.com"] });
      expect((client.messages.forward.mock.calls[0] as unknown[])[2]).toMatchObject({
        "Idempotency-Key": expect.stringMatching(UUID_V4_RE),
      });

      await toolkit.execute("send_draft", { draftId: "drf_1" });
      expect((client.drafts.send.mock.calls[0] as unknown[])[2]).toMatchObject({
        "Idempotency-Key": expect.stringMatching(UUID_V4_RE),
      });
    });

    it("auto-generates UUIDv4 messageId on A2A tools and preserves caller-supplied messageId", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({ client, preset: "a2a" });

      await toolkit.execute("send_a2a_message", {
        handle: "peer",
        text: "hello",
        messageId: "caller-msg-1",
      });
      expect(
        ((client.a2A.sendTask.mock.calls[0] as unknown[])[1] as { params: { message: { messageId: string } } }).params
          .message.messageId,
      ).toBe("caller-msg-1");

      await toolkit.execute("call_external_a2a_agent", {
        targetCardUrl: "https://agent.example.com/.well-known/agent-card.json",
        text: "ping",
      });
      expect(
        ((client.a2A.callExternal.mock.calls[0] as unknown[])[0] as { message: { messageId: string } }).message
          .messageId,
      ).toMatch(UUID_V4_RE);

      await toolkit.execute("update_a2a_task", {
        taskId: "tsk_1",
        state: "TASK_STATE_COMPLETED",
        text: "Done",
      });
      expect(
        ((client.a2A.updateTask.mock.calls[0] as unknown[])[1] as { message: { messageId: string } }).message.messageId,
      ).toMatch(UUID_V4_RE);

      await toolkit.execute("update_a2a_task", {
        taskId: "tsk_1",
        state: "TASK_STATE_WORKING",
        text: "In progress",
        messageId: "caller-update-msg-1",
      });
      expect(
        ((client.a2A.updateTask.mock.calls[1] as unknown[])[1] as { message: { messageId: string } }).message.messageId,
      ).toBe("caller-update-msg-1");
    });
  });

  describe("7. onBeforeExternalWrite approval hook", () => {
    it("runs on external_write tools, skips read/private_write, and respects approved true/false", async () => {
      const client = createMockClient();
      const seen: ExternalWriteApprovalRequest[] = [];
      let allow = false;

      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_1",
        onBeforeExternalWrite: async (req) => {
          seen.push(req);
          return allow
            ? { approved: true }
            : { approved: false, reason: "Human review required" };
        },
      });

      // read and private_write must NOT trigger hook
      await expect(toolkit.execute("list_inboxes", {})).resolves.toMatchObject({ ok: true });
      await expect(
        toolkit.execute("create_draft", { to: ["x@example.com"], subject: "Draft" }),
      ).resolves.toMatchObject({ ok: true });
      expect(seen).toHaveLength(0);

      // external_write denied
      const denied = await toolkit.execute("send_email", {
        to: ["x@example.com"],
        subject: "Outbound",
        text: "Hello",
      });
      expect(denied.ok).toBe(false);
      if (!denied.ok) {
        expect(denied.error.code).toBe("approval_denied");
        expect(denied.error.message).toContain("Human review required");
      }
      expect(seen).toHaveLength(1);
      expect(seen[0]?.toolName).toBe("send_email");
      expect(seen[0]?.safetyTier).toBe("external_write");
      expect(seen[0]?.arguments.inboxId).toBe("inb_1");
      expect(client.messages.send).not.toHaveBeenCalled();

      // external_write approved
      allow = true;
      const approved = await toolkit.execute("send_email", {
        to: ["x@example.com"],
        subject: "Outbound",
        text: "Hello",
      });
      expect(approved.ok).toBe(true);
      expect(client.messages.send).toHaveBeenCalledTimes(1);
    });
  });

  describe("8. All 28 handlers invoke exact @agentmailer/sdk methods and parameter shapes", () => {
    it("maps every one of the 28 tools accurately to the SDK", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_1",
        defaultPodId: "pod_1",
        callerHandle: "my-agent",
      });

      // 1. list_inboxes
      await expect(
        toolkit.execute("list_inboxes", { limit: 25, pageToken: "pg_1" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.inboxes.list).toHaveBeenCalledWith({ limit: 25, page_token: "pg_1" });

      // 2. list_threads
      await expect(
        toolkit.execute("list_threads", {
          limit: 10,
          pageToken: "pg_2",
          label: "support",
          query: "invoice",
          before: "2026-12-01T00:00:00Z",
          after: "2026-01-01T00:00:00Z",
          direction: "inbound",
          unreadOnly: true,
          starredOnly: false,
          includeArchived: true,
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.threads.list).toHaveBeenCalledWith("inb_1", {
        limit: 10,
        page_token: "pg_2",
        label: "support",
        query: "invoice",
        before: "2026-12-01T00:00:00Z",
        after: "2026-01-01T00:00:00Z",
        direction: "inbound",
        unread_only: true,
        starred_only: false,
        include_archived: true,
      });

      // 3. get_thread
      await expect(toolkit.execute("get_thread", { threadId: "thr_1" })).resolves.toMatchObject({
        ok: true,
      });
      expect(client.threads.get).toHaveBeenCalledWith("inb_1", "thr_1");

      // 4. list_messages
      await expect(
        toolkit.execute("list_messages", {
          limit: 5,
          pageToken: "pg_3",
          threadId: "thr_1",
          unreadOnly: true,
          starredOnly: true,
          includeArchived: false,
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.messages.list).toHaveBeenCalledWith("inb_1", {
        limit: 5,
        page_token: "pg_3",
        thread_id: "thr_1",
        unread_only: true,
        starred_only: true,
        include_archived: false,
      });

      // 5. get_message
      await expect(toolkit.execute("get_message", { messageId: "msg_1" })).resolves.toMatchObject({
        ok: true,
      });
      expect(client.messages.get).toHaveBeenCalledWith("inb_1", "msg_1");

      // 6. list_smart_labels
      await expect(
        toolkit.execute("list_smart_labels", { enabled: true }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.smartLabels.list).toHaveBeenCalledWith({ podId: "pod_1", enabled: true });

      // 7. get_deliverability_summary
      await expect(
        toolkit.execute("get_deliverability_summary", { range: "30d" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.deliverability.summary).toHaveBeenCalledWith({
        podId: "pod_1",
        range: "30d",
      });

      // 8. list_suppressions
      await expect(
        toolkit.execute("list_suppressions", {
          reason: "hard_bounce",
          query: "bad@",
          limit: 20,
          cursor: "cur_1",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.suppressions.list).toHaveBeenCalledWith({
        reason: "hard_bounce",
        query: "bad@",
        limit: 20,
        cursor: "cur_1",
      });

      // 9. lookup_contacts
      await expect(
        toolkit.execute("lookup_contacts", { emailDomain: "example.com" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.contacts.lookup).toHaveBeenCalledWith({
        emailDomain: "example.com",
        "AgentMailer-Identity": "my-agent",
      });

      // 10. resolve_peer
      await expect(
        toolkit.execute("resolve_peer", { handle: "peer-1" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.peers.resolve).toHaveBeenCalledWith({
        handle: "peer-1",
        "AgentMailer-Identity": "my-agent",
      });

      // 11. get_a2a_agent_card
      await expect(
        toolkit.execute("get_a2a_agent_card", { handle: "peer-1" }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.a2A.getAgentCard).toHaveBeenCalledWith("peer-1", {
        "AgentMailer-Identity": "my-agent",
      });

      // 12. list_a2a_tasks
      await expect(
        toolkit.execute("list_a2a_tasks", {
          direction: "outbound",
          state: "TASK_STATE_WORKING",
          limit: 15,
          pageToken: "pt_1",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.a2A.listTasks).toHaveBeenCalledWith({
        direction: "outbound",
        state: "TASK_STATE_WORKING",
        limit: 15,
        pageToken: "pt_1",
        "AgentMailer-Identity": "my-agent",
      });

      // 13. get_a2a_task
      await expect(
        toolkit.execute("get_a2a_task", { taskId: "tsk_1", historyLength: 3 }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.a2A.getTask).toHaveBeenCalledWith("tsk_1", {
        historyLength: 3,
        "AgentMailer-Identity": "my-agent",
      });

      // 14. create_draft
      await expect(
        toolkit.execute("create_draft", {
          to: ["user@example.com"],
          subject: "Hello",
          text: "Body",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.drafts.create).toHaveBeenCalledWith("inb_1", {
        to: ["user@example.com"],
        subject: "Hello",
        text: "Body",
      });

      // 15. update_draft
      await expect(
        toolkit.execute("update_draft", {
          draftId: "drf_1",
          subject: "Updated",
          expectedVersion: 1,
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.drafts.update).toHaveBeenCalledWith("inb_1", "drf_1", {
        subject: "Updated",
        expectedVersion: 1,
      });

      // 16. update_thread_state
      await expect(
        toolkit.execute("update_thread_state", {
          threadId: "thr_1",
          isRead: true,
          isStarred: true,
          archived: false,
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.threads.updateState).toHaveBeenCalledWith("inb_1", "thr_1", {
        isRead: true,
        isStarred: true,
        archived: false,
      });

      // 17. update_thread_labels
      await expect(
        toolkit.execute("update_thread_labels", {
          threadId: "thr_1",
          add: ["billing"],
          remove: ["triage"],
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.labels.updateThread).toHaveBeenCalledWith("thr_1", {
        add: ["billing"],
        remove: ["triage"],
      });

      // 18. send_email
      await expect(
        toolkit.execute("send_email", {
          to: ["user@example.com"],
          subject: "Hi",
          text: "Body",
          idempotencyKey: "idem_send",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.messages.send).toHaveBeenCalledWith("inb_1", {
        "Idempotency-Key": "idem_send",
        body: {
          to: ["user@example.com"],
          subject: "Hi",
          text: "Body",
        },
      });

      // 19. reply_to_message
      await expect(
        toolkit.execute("reply_to_message", {
          messageId: "msg_1",
          text: "Thanks",
          idempotencyKey: "idem_reply",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.messages.reply).toHaveBeenCalledWith("inb_1", "msg_1", {
        "Idempotency-Key": "idem_reply",
        body: { text: "Thanks" },
      });

      // 20. forward_message
      await expect(
        toolkit.execute("forward_message", {
          messageId: "msg_1",
          to: ["other@example.com"],
          text: "FYI",
          idempotencyKey: "idem_fwd",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.messages.forward).toHaveBeenCalledWith("inb_1", "msg_1", {
        "Idempotency-Key": "idem_fwd",
        body: { to: ["other@example.com"], text: "FYI" },
      });

      // 21. send_draft
      await expect(
        toolkit.execute("send_draft", {
          draftId: "drf_1",
          expectedVersion: 2,
          idempotencyKey: "idem_draft",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.drafts.send).toHaveBeenCalledWith("inb_1", "drf_1", {
        "Idempotency-Key": "idem_draft",
        expectedVersion: 2,
      });

      // 22. preview_smart_label
      await expect(
        toolkit.execute("preview_smart_label", {
          prompt: "Flag billing inquiries",
          minConfidence: 0.8,
          limit: 10,
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.smartLabels.preview).toHaveBeenCalledWith({
        prompt: "Flag billing inquiries",
        minConfidence: 0.8,
        podId: "pod_1",
        limit: 10,
      });

      // 23. create_suppression
      await expect(
        toolkit.execute("create_suppression", {
          email: "bounce@example.com",
          reason: "manual",
          note: "Opted out",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.suppressions.create).toHaveBeenCalledWith({
        email: "bounce@example.com",
        reason: "manual",
        note: "Opted out",
      });

      // 24. send_a2a_message
      await expect(
        toolkit.execute("send_a2a_message", {
          handle: "peer-1",
          text: "Run audit",
          messageId: "m_24",
          contextId: "ctx_24",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.a2A.sendTask).toHaveBeenCalledWith(
        "peer-1",
        expect.objectContaining({
          "A2A-Version": "1.0",
          "AgentMailer-Identity": "my-agent",
          jsonrpc: "2.0",
          method: "SendMessage",
          params: {
            message: {
              messageId: "m_24",
              role: "ROLE_USER",
              parts: [{ text: "Run audit" }],
              contextId: "ctx_24",
            },
          },
        }),
      );

      // 25. update_a2a_task
      await expect(
        toolkit.execute("update_a2a_task", {
          taskId: "tsk_1",
          state: "TASK_STATE_COMPLETED",
          text: "All done",
          messageId: "m_25",
          artifacts: [{ artifactId: "art_1", parts: [{ text: "report" }] }],
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.a2A.updateTask).toHaveBeenCalledWith("tsk_1", {
        "AgentMailer-Identity": "my-agent",
        state: "TASK_STATE_COMPLETED",
        message: {
          messageId: "m_25",
          role: "ROLE_AGENT",
          parts: [{ text: "All done" }],
        },
        artifacts: [{ artifactId: "art_1", parts: [{ text: "report" }] }],
      });

      // 26. call_external_a2a_agent
      await expect(
        toolkit.execute("call_external_a2a_agent", {
          targetCardUrl: "https://remote.example.com/.well-known/agent-card.json",
          text: "Summarize",
          messageId: "m_26",
          contextId: "ctx_26",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.a2A.callExternal).toHaveBeenCalledWith({
        "AgentMailer-Identity": "my-agent",
        targetCardUrl: "https://remote.example.com/.well-known/agent-card.json",
        contextId: "ctx_26",
        message: {
          messageId: "m_26",
          role: "ROLE_USER",
          parts: [{ text: "Summarize" }],
          contextId: "ctx_26",
        },
      });

      // 27. create_a2a_push_config
      await expect(
        toolkit.execute("create_a2a_push_config", {
          taskId: "tsk_1",
          url: "https://hooks.example.com/a2a",
          token: "verify-tok",
          authSchemes: ["Bearer"],
          authCredentials: "cb-cred",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.a2A.createPushConfig).toHaveBeenCalledWith("tsk_1", {
        "AgentMailer-Identity": "my-agent",
        url: "https://hooks.example.com/a2a",
        token: "verify-tok",
        authentication: {
          schemes: ["Bearer"],
          credentials: "cb-cred",
        },
      });

      // 28. link_thread_to_a2a_context
      await expect(
        toolkit.execute("link_thread_to_a2a_context", {
          emailThreadId: "thr_1",
          a2aContextId: "ctx_1",
          note: "Related ticket",
        }),
      ).resolves.toMatchObject({ ok: true });
      expect(client.conversationLinks.create).toHaveBeenCalledWith({
        "AgentMailer-Identity": "my-agent",
        emailThreadId: "thr_1",
        a2aContextId: "ctx_1",
        note: "Related ticket",
      });
    });
  });

  describe("9. Secret redaction in caught SDK errors", () => {
    it("redacts Bearer tokens, x-api-key, am_live_, sk-, whsec_, raw apiKey, and multi-token Authorization headers", async () => {
      const fakeBearer = ["Bearer", "tok_" + "a".repeat(36)].join(" ");
      const fakeApiKey = ["am", "live", "x".repeat(24)].join("_");
      const fakeSkDash = ["sk", "prod" + "9".repeat(20)].join("-");
      const fakeSkUnder = ["sk", "test" + "8".repeat(20)].join("_");
      const fakeWhsec = ["whsec", "w".repeat(24)].join("_");
      const fakeMultiAuth = ["Authorization:", "Token", "mysecret" + "7".repeat(12)].join(" ");
      const fakeQuotedAuth = `"authorization": "${["ApiKey", "qsecret" + "5".repeat(12)].join(" ")}"`;
      const fakeHeader = ["x-api-key:", "key_" + "b".repeat(20)].join(" ");
      const customRawKey = "custom_raw_tenant_secret_" + "z".repeat(12);

      const client = createMockClient();
      client.inboxes.list.mockRejectedValueOnce(
        Object.assign(
          new Error(
            `Auth failed for ${fakeBearer}, ${fakeHeader}, key=${fakeApiKey}, ` +
              `${fakeSkDash}, ${fakeSkUnder}, ${fakeWhsec}, ${fakeMultiAuth}, ` +
              `${fakeQuotedAuth}, raw=${customRawKey}`,
          ),
          { statusCode: 401 },
        ),
      );

      const toolkit = createAgentMailerToolkit({ client, apiKey: customRawKey });
      const res = await toolkit.execute("list_inboxes", {});
      expect(res.ok).toBe(false);
      if (!res.ok) {
        expect(res.error.statusCode).toBe(401);
        expect(res.error.message).not.toContain("tok_" + "a".repeat(10));
        expect(res.error.message).not.toContain("key_" + "b".repeat(10));
        expect(res.error.message).not.toContain(fakeApiKey);
        expect(res.error.message).not.toContain("prod" + "9".repeat(10));
        expect(res.error.message).not.toContain("test" + "8".repeat(10));
        expect(res.error.message).not.toContain("w".repeat(12));
        expect(res.error.message).not.toContain("mysecret" + "7".repeat(8));
        expect(res.error.message).not.toContain("qsecret" + "5".repeat(8));
        expect(res.error.message).not.toContain(customRawKey);
        expect(res.error.message).toContain("[REDACTED");
      }

      const direct = redactSecrets(
        `${fakeMultiAuth}; ${fakeHeader}; ${fakeApiKey}; ${fakeSkDash}; ${fakeWhsec}; ${customRawKey}`,
        [customRawKey],
      );
      expect(direct).not.toContain("mysecret" + "7".repeat(8));
      expect(direct).not.toContain("key_" + "b".repeat(10));
      expect(direct).not.toContain(fakeApiKey);
      expect(direct).not.toContain("prod" + "9".repeat(10));
      expect(direct).not.toContain("w".repeat(12));
      expect(direct).not.toContain(customRawKey);
    });

    it("redacts Token scheme, remote_authorization/remoteAuthorization, and per-call opaque credentials", async () => {
      const tokVal = "tokval_" + "t".repeat(16);
      const remoteSnake = "rem_snake_" + "r".repeat(14);
      const remoteCamel = "rem_camel_" + "c".repeat(14);
      const direct = redactSecrets(
        `Token ${tokVal}; remote_authorization=${remoteSnake}; 'remote_authorization': '${remoteSnake}'; remoteAuthorization: ${remoteCamel}`,
      );
      expect(direct).not.toContain(tokVal);
      expect(direct).not.toContain(remoteSnake);
      expect(direct).not.toContain(remoteCamel);

      const opaqueRemote = "opaque_remote_cred_" + "x".repeat(12);
      const opaquePushCred = "opaque_push_cred_" + "y".repeat(12);
      const opaquePushTok = "opaque_push_tok_" + "z".repeat(12);

      const client = createMockClient();
      client.a2A.callExternal.mockRejectedValueOnce(
        new Error(`Remote server rejected credential ${opaqueRemote}`),
      );
      client.a2A.createPushConfig.mockRejectedValueOnce(
        new Error(`Push webhook failed with ${opaquePushCred} and ${opaquePushTok}`),
      );

      const toolkit = createAgentMailerToolkit({ client, preset: "a2a" });

      const extRes = await toolkit.execute("call_external_a2a_agent", {
        targetCardUrl: "https://remote.example.com/.well-known/agent-card.json",
        text: "hello",
        remoteAuthorization: opaqueRemote,
      });
      expect(extRes.ok).toBe(false);
      if (!extRes.ok) {
        expect(extRes.error.code).toBe("sdk_error");
        expect(extRes.error.message).not.toContain(opaqueRemote);
        expect(extRes.error.message).toContain("[REDACTED]");
      }

      const pushRes = await toolkit.execute("create_a2a_push_config", {
        taskId: "tsk_1",
        url: "https://hooks.example.com/a2a",
        token: opaquePushTok,
        authSchemes: ["Bearer"],
        authCredentials: opaquePushCred,
      });
      expect(pushRes.ok).toBe(false);
      if (!pushRes.ok) {
        expect(pushRes.error.code).toBe("sdk_error");
        expect(pushRes.error.message).not.toContain(opaquePushCred);
        expect(pushRes.error.message).not.toContain(opaquePushTok);
        expect(pushRes.error.message).toContain("[REDACTED]");
      }

      // Also verify approval hook denial/error messages redact per-call opaque credentials
      const hookToolkit = createAgentMailerToolkit({
        client,
        preset: "a2a",
        onBeforeExternalWrite: () => ({
          approved: false,
          reason: `Denied credential ${opaqueRemote}`,
        }),
      });
      const deniedRes = await hookToolkit.execute("call_external_a2a_agent", {
        targetCardUrl: "https://remote.example.com/.well-known/agent-card.json",
        text: "hello",
        remoteAuthorization: opaqueRemote,
      });
      expect(deniedRes.ok).toBe(false);
      if (!deniedRes.ok) {
        expect(deniedRes.error.code).toBe("approval_denied");
        expect(deniedRes.error.message).not.toContain(opaqueRemote);
        expect(deniedRes.error.message).toContain("[REDACTED]");
      }
    });
  });

  describe("10. Edge-case validation & safety invariants", () => {
    it("returns invalid_arguments when inboxId is omitted and no defaultInboxId is configured", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({ client, preset: "read-only" });

      const res = await toolkit.execute("list_threads", {});
      expect(res.ok).toBe(false);
      if (!res.ok) {
        expect(res.error.code).toBe("invalid_arguments");
        expect(res.error.details?.[0]?.path).toBe("inboxId");
      }
    });

    it("enforces handler-level cross-field invariants BEFORE invoking onBeforeExternalWrite", async () => {
      const client = createMockClient();
      const approvalHook = vi.fn(() => ({ approved: true }));
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "a2a",
        onBeforeExternalWrite: approvalHook,
      });

      const emptySend = await toolkit.execute("send_a2a_message", { handle: "peer-1" });
      expect(emptySend.ok).toBe(false);
      if (!emptySend.ok) expect(emptySend.error.code).toBe("invalid_arguments");

      const emptyExternal = await toolkit.execute("call_external_a2a_agent", {
        targetCardUrl: "https://remote.example.com/.well-known/agent-card.json",
      });
      expect(emptyExternal.ok).toBe(false);
      if (!emptyExternal.ok) expect(emptyExternal.error.code).toBe("invalid_arguments");

      const badPush = await toolkit.execute("create_a2a_push_config", {
        taskId: "tsk_1",
        url: "https://hooks.example.com/a2a",
        authCredentials: "cred",
      });
      expect(badPush.ok).toBe(false);
      if (!badPush.ok) expect(badPush.error.code).toBe("invalid_arguments");

      // Invalid targetCardUrl / push url schemes fail fast before approval hook
      const badExternalUrl = await toolkit.execute("call_external_a2a_agent", {
        targetCardUrl: "ftp://bad.example.com/card.json",
        text: "hi",
      });
      expect(badExternalUrl.ok).toBe(false);
      if (!badExternalUrl.ok) {
        expect(badExternalUrl.error.code).toBe("invalid_arguments");
        expect(badExternalUrl.error.details?.[0]?.path).toBe("targetCardUrl");
      }

      const badPushUrl = await toolkit.execute("create_a2a_push_config", {
        taskId: "tsk_1",
        url: "javascript:alert(1)",
      });
      expect(badPushUrl.ok).toBe(false);
      if (!badPushUrl.ok) {
        expect(badPushUrl.error.code).toBe("invalid_arguments");
        expect(badPushUrl.error.details?.[0]?.path).toBe("url");
      }

      // update_a2a_task rejects orphaned role or messageId when text/parts are omitted
      const orphanedRole = await toolkit.execute("update_a2a_task", {
        taskId: "tsk_1",
        state: "TASK_STATE_WORKING",
        role: "ROLE_AGENT",
      });
      expect(orphanedRole.ok).toBe(false);
      if (!orphanedRole.ok) {
        expect(orphanedRole.error.code).toBe("invalid_arguments");
        expect(orphanedRole.error.details?.[0]?.path).toBe("role");
      }

      const orphanedMsgId = await toolkit.execute("update_a2a_task", {
        taskId: "tsk_1",
        state: "TASK_STATE_WORKING",
        messageId: "msg_orphan",
      });
      expect(orphanedMsgId.ok).toBe(false);
      if (!orphanedMsgId.ok) {
        expect(orphanedMsgId.error.code).toBe("invalid_arguments");
        expect(orphanedMsgId.error.details?.[0]?.path).toBe("messageId");
      }

      // None of the invalid cross-field calls may invoke the external-write approval hook
      expect(approvalHook).not.toHaveBeenCalled();

      // update_a2a_task without text/parts omits message cleanly
      const statusOnly = await toolkit.execute("update_a2a_task", {
        taskId: "tsk_1",
        state: "TASK_STATE_WORKING",
      });
      expect(statusOnly.ok).toBe(true);
      expect(approvalHook).toHaveBeenCalledTimes(1);
      expect(client.a2A.updateTask).toHaveBeenCalledWith("tsk_1", {
        state: "TASK_STATE_WORKING",
      });
    });

    it("validates ISO 8601 timestamps on before, after, and sendAt in Step 2", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "draft-first",
        defaultInboxId: "inb_1",
      });

      for (const [toolName, args, expectedPath] of [
        ["list_threads", { before: "not-a-timestamp" }, "before"],
        ["list_threads", { after: "2026-02-30T00:00:00Z" }, "after"],
        ["list_messages", { before: "12/01/2026" }, "before"],
        ["list_messages", { after: "2026-01-01T25:00:00Z" }, "after"],
        ["create_draft", { sendAt: "tomorrow" }, "sendAt"],
        ["update_draft", { draftId: "drf_1", sendAt: "2026-13-01T00:00:00Z" }, "sendAt"],
      ] as const) {
        const res = await toolkit.execute(toolName, args);
        expect(res.ok, `${toolName} with ${JSON.stringify(args)} should fail`).toBe(false);
        if (!res.ok) {
          expect(res.error.code).toBe("invalid_arguments");
          expect(res.error.details?.[0]?.path).toBe(expectedPath);
        }
      }

      expect(client.threads.list).not.toHaveBeenCalled();
      expect(client.messages.list).not.toHaveBeenCalled();
      expect(client.drafts.create).not.toHaveBeenCalled();
      expect(client.drafts.update).not.toHaveBeenCalled();

      // Valid ISO 8601 timestamps succeed
      await expect(
        toolkit.execute("list_threads", {
          before: "2026-12-01T00:00:00Z",
          after: "2026-01-15T09:30:00+05:30",
        }),
      ).resolves.toMatchObject({ ok: true });
      await expect(
        toolkit.execute("create_draft", {
          to: ["user@example.com"],
          sendAt: "2026-12-25T09:00:00Z",
        }),
      ).resolves.toMatchObject({ ok: true });
    });

    it("rejects empty or array thread responses during lockInbox ownership checks and blocks prototype-pollution keys", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_locked",
        lockInbox: true,
      });

      client.threads.get.mockResolvedValueOnce({} as never);
      const emptyObjRes = await toolkit.execute("update_thread_labels", {
        threadId: "thr_empty",
        add: ["vip"],
      });
      expect(emptyObjRes.ok).toBe(false);
      if (!emptyObjRes.ok) expect(emptyObjRes.error.code).toBe("inbox_scope_violation");

      client.threads.get.mockResolvedValueOnce([] as never);
      const arrayRes = await toolkit.execute("update_thread_labels", {
        threadId: "thr_arr",
        add: ["vip"],
      });
      expect(arrayRes.ok).toBe(false);
      if (!arrayRes.ok) expect(arrayRes.error.code).toBe("inbox_scope_violation");

      const parsedPolluted = JSON.parse('{"__proto__":{"polluted":true},"metadata":{"constructor":"bad"}}') as Record<
        string,
        unknown
      >;
      const openSchema: JsonSchemaObject = {
        type: "object",
        additionalProperties: true,
        properties: {
          metadata: { type: "object", additionalProperties: true },
        },
        required: [],
      };
      const pollutedResult = validateToolArguments(openSchema, parsedPolluted);
      expect(pollutedResult.valid).toBe(false);
    });

    it("triggers onBeforeExternalWrite on all 9 external_write tools", async () => {
      const client = createMockClient();
      const seenTools: string[] = [];
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_1",
        onBeforeExternalWrite: (req) => {
          seenTools.push(req.toolName);
          return { approved: false, reason: "blocked in test" };
        },
      });

      const externalCalls: Array<[string, Record<string, unknown>]> = [
        ["send_email", { to: ["a@example.com"], text: "hi" }],
        ["reply_to_message", { messageId: "msg_1", text: "hi" }],
        ["forward_message", { messageId: "msg_1", to: ["b@example.com"] }],
        ["send_draft", { draftId: "drf_1" }],
        ["create_suppression", { email: "c@example.com" }],
        ["send_a2a_message", { handle: "peer-1", text: "hi" }],
        ["update_a2a_task", { taskId: "tsk_1", state: "TASK_STATE_WORKING" }],
        [
          "call_external_a2a_agent",
          { targetCardUrl: "https://remote.example.com/.well-known/agent-card.json", text: "hi" },
        ],
        ["create_a2a_push_config", { taskId: "tsk_1", url: "https://hooks.example.com/a2a" }],
      ];

      for (const [name, args] of externalCalls) {
        const res = await toolkit.execute(name, args);
        expect(res.ok).toBe(false);
        if (!res.ok) expect(res.error.code).toBe("approval_denied");
      }

      const expectedExternal = TOOL_DEFINITIONS.filter((t) => t.safetyTier === "external_write").map(
        (t) => t.name,
      );
      expect(seenTools).toEqual(expectedExternal);
      expect(seenTools).toHaveLength(9);
    });

    it("supports stripNullOptionals through execute() for strict-mode callers", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "read-only",
        defaultInboxId: "inb_1",
      });

      const rejected = await toolkit.execute("list_threads", {
        inboxId: null,
        limit: null,
        query: "invoice",
      });
      expect(rejected.ok).toBe(false);

      const accepted = await toolkit.execute(
        "list_threads",
        { inboxId: null, limit: null, query: "invoice" },
        { stripNullOptionals: true },
      );
      expect(accepted.ok).toBe(true);
      expect(client.threads.list).toHaveBeenCalledWith("inb_1", { query: "invoice" });
    });
  });
});
