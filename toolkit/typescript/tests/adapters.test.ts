import { readFileSync } from "node:fs";
import { createRequire } from "node:module";
import path from "node:path";
import { fileURLToPath, pathToFileURL } from "node:url";
import { describe, expect, it, vi } from "vitest";
import {
  createAgentMailerToolkit,
  TOOL_DEFINITIONS,
  type AgentMailerClientLike,
  type JsonSchemaObject,
  type JsonSchemaProperty,
} from "../src/index.js";
import { toAiSdkTools } from "../src/adapters/ai-sdk.js";
import { handleAnthropicToolUse, toAnthropicTools } from "../src/adapters/anthropic.js";
import { toLangChainTools } from "../src/adapters/langchain.js";
import { toMastraTools } from "../src/adapters/mastra.js";
import {
  handleOpenAiToolCall,
  toOpenAiAgentsTools,
  toOpenAiFunctionTools,
  toOpenAiStrictSchema,
} from "../src/adapters/openai.js";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const PKG_ROOT = path.resolve(__dirname, "..");

function createMockClient() {
  const client = {
    inboxes: {
      list: vi.fn(async () => ({ inboxes: [{ id: "inb_1" }] })),
    },
    threads: {
      list: vi.fn(async () => ({ threads: [{ id: "thr_1" }] })),
      get: vi.fn(async (_inboxId: string, threadId: string) => ({
        thread: { id: threadId, subject: "Hello" },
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

function assertStrictObjectInvariants(
  node: JsonSchemaProperty,
  original: JsonSchemaProperty,
  pathLabel: string,
): void {
  expect(node.minLength, `${pathLabel}.minLength must be stripped in strict mode`).toBeUndefined();
  expect(node.maxLength, `${pathLabel}.maxLength must be stripped in strict mode`).toBeUndefined();

  const isObjectNode =
    node.type === "object" ||
    (Array.isArray(node.type) && node.type.includes("object")) ||
    node.properties !== undefined;

  if (isObjectNode) {
    expect(node.additionalProperties, `${pathLabel}.additionalProperties`).toBe(false);
    expect(node.properties, `${pathLabel}.properties`).toBeDefined();
    const keys = Object.keys(node.properties ?? {});
    expect(node.required, `${pathLabel}.required`).toEqual(keys);

    const origRequired = new Set(original.required ?? []);
    const origProps = original.properties ?? {};
    for (const key of keys) {
      const child = node.properties![key];
      const origChild = origProps[key];
      const childPath = `${pathLabel}.${key}`;
      expect(child.type, `${childPath}.type must be explicitly defined`).toBeDefined();
      if (!origRequired.has(key)) {
        expect(
          Array.isArray(child.type) && child.type.includes("null"),
          `${childPath} should allow null`,
        ).toBe(true);
        if (origChild?.enum !== undefined) {
          expect(child.enum, `${childPath}.enum should allow null`).toContain(null);
        }
      } else if (origChild?.type !== undefined && !Array.isArray(origChild.type)) {
        expect(child.type, `${childPath} required property should stay non-null`).toBe(
          origChild.type,
        );
      }
      if (origChild) {
        assertStrictObjectInvariants(child, origChild, childPath);
      }
    }
  }

  if (node.items && original.items) {
    assertStrictObjectInvariants(node.items, original.items, `${pathLabel}[]`);
  }
}

describe("Framework adapters", () => {
  describe("1. @agentmailer/toolkit/ai-sdk (toAiSdkTools)", () => {
    it("defaults to Vercel AI SDK v5 (inputSchema, no parameters) and executes via toolkit", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "read-only",
        defaultInboxId: "inb_default",
      });

      const tools = toAiSdkTools(toolkit);
      expect(Object.keys(tools)).toEqual(toolkit.getToolNames());

      const listThreads = tools.list_threads;
      expect(listThreads.description).toBe(toolkit.getTool("list_threads")?.description);
      expect(listThreads.inputSchema).toEqual(toolkit.getTool("list_threads")?.inputSchema);
      expect("parameters" in listThreads).toBe(false);

      const result = await listThreads.execute({ limit: 5 });
      expect(result.ok).toBe(true);
      expect(client.threads.list).toHaveBeenCalledWith("inb_default", { limit: 5 });
    });

    it("supports version: 4 (parameters, no inputSchema) and optional jsonSchema wrapper", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({ client, preset: "read-only" });
      const jsonSchema = vi.fn((schema: JsonSchemaObject) => ({
        __wrapped: true,
        schema,
      }));

      const v4Tools = toAiSdkTools(toolkit, { version: 4, jsonSchema });
      expect(jsonSchema).toHaveBeenCalledTimes(13);

      const listInboxes = v4Tools.list_inboxes;
      expect("inputSchema" in listInboxes).toBe(false);
      expect(listInboxes.parameters).toEqual({
        __wrapped: true,
        schema: toolkit.getTool("list_inboxes")?.inputSchema,
      });

      const res = await listInboxes.execute({ limit: 10 });
      expect(res.ok).toBe(true);
      expect(client.inboxes.list).toHaveBeenCalledWith({ limit: 10 });
    });

    it("invokes jsonSchema wrapper in v5 mode as well", () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({ client, preset: "a2a" });
      const jsonSchema = vi.fn((schema: JsonSchemaObject) => ({ wrappedV5: schema }));

      const v5Tools = toAiSdkTools(toolkit, { jsonSchema });
      expect(jsonSchema).toHaveBeenCalledTimes(11);
      expect(v5Tools.get_a2a_agent_card.inputSchema).toEqual({
        wrappedV5: toolkit.getTool("get_a2a_agent_card")?.inputSchema,
      });
    });

    it("accepts a Vercel AI SDK mutable JSONSchema7-typed jsonSchema helper without casting", () => {
      type JSONSchema7TypeName =
        | "string"
        | "number"
        | "integer"
        | "boolean"
        | "object"
        | "array"
        | "null";
      type JSONSchema7Type =
        | string
        | number
        | boolean
        | { [key: string]: JSONSchema7Type }
        | JSONSchema7Type[]
        | null;
      type JSONSchema7Definition = SimulatedJSONSchema7 | boolean;
      interface SimulatedJSONSchema7 {
        type?: JSONSchema7TypeName | JSONSchema7TypeName[];
        description?: string;
        enum?: JSONSchema7Type[];
        minimum?: number;
        maximum?: number;
        minLength?: number;
        maxLength?: number;
        minItems?: number;
        maxItems?: number;
        items?: JSONSchema7Definition | JSONSchema7Definition[];
        properties?: { [key: string]: JSONSchema7Definition };
        required?: string[];
        additionalProperties?: JSONSchema7Definition;
      }

      interface SimulatedAiSdkSchema<T = unknown> {
        readonly jsonSchema: SimulatedJSONSchema7;
        readonly _type?: T;
      }

      function simulatedVercelJsonSchema<PARAMETERS = unknown>(
        schema: SimulatedJSONSchema7,
        _options?: { validate?: (value: unknown) => { success: true; value: PARAMETERS } },
      ): SimulatedAiSdkSchema<PARAMETERS> {
        return { jsonSchema: schema };
      }

      function simplifiedMutableWrapper(schema: {
        type?: string | string[];
        required?: string[];
        properties?: Record<string, unknown>;
        additionalProperties?: boolean;
      }): { wrapped: true; type?: string | string[] } {
        return { wrapped: true, type: schema.type };
      }

      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({ client, preset: "read-only" });

      // Both helpers must be directly assignable with zero casts under strict TypeScript
      const v5Tools = toAiSdkTools(toolkit, { jsonSchema: simulatedVercelJsonSchema });
      expect(v5Tools.list_inboxes.inputSchema.jsonSchema.type).toBe("object");
      expect(v5Tools.list_inboxes.inputSchema.jsonSchema.additionalProperties).toBe(false);

      const v4Tools = toAiSdkTools(toolkit, {
        version: 4,
        jsonSchema: simulatedVercelJsonSchema,
      });
      expect(v4Tools.get_thread.parameters.jsonSchema.required).toEqual(["threadId"]);

      const simplifiedTools = toAiSdkTools(toolkit, { jsonSchema: simplifiedMutableWrapper });
      expect(simplifiedTools.list_inboxes.inputSchema).toEqual({ wrapped: true, type: "object" });
    });
  });

  describe("2. @agentmailer/toolkit/openai", () => {
    it("recursively enforces OpenAI strict schema invariants across all 28 manifest tools", () => {
      for (const tool of TOOL_DEFINITIONS) {
        const snapshotBefore = JSON.stringify(tool.inputSchema);
        const strictSchema = toOpenAiStrictSchema(tool.inputSchema);

        // Input schema is never mutated
        expect(JSON.stringify(tool.inputSchema)).toBe(snapshotBefore);

        // Top-level object stays non-null "object"
        expect(strictSchema.type).toBe("object");
        assertStrictObjectInvariants(strictSchema, tool.inputSchema, tool.name);
      }

      // Verify untyped `{}` A2A part `data` gets an explicit nullable type
      const sendA2a = TOOL_DEFINITIONS.find((t) => t.name === "send_a2a_message")!;
      const strictA2a = toOpenAiStrictSchema(sendA2a.inputSchema);
      expect(sendA2a.inputSchema.properties.parts.items?.properties?.data).toEqual({});
      expect(strictA2a.properties.parts.items?.properties?.data.type).toEqual([
        "string",
        "number",
        "boolean",
        "null",
      ]);

      // Verify minLength/maxLength are stripped in strict mode but preserved on canonical schema
      const getThread = TOOL_DEFINITIONS.find((t) => t.name === "get_thread")!;
      expect(getThread.inputSchema.properties.threadId.minLength).toBe(1);
      const strictGetThread = toOpenAiStrictSchema(getThread.inputSchema);
      expect("minLength" in strictGetThread.properties.threadId).toBe(false);
      expect("maxLength" in strictGetThread.properties.threadId).toBe(false);
      expect(getThread.inputSchema.properties.threadId.minLength).toBe(1);
    });

    it("recursively transforms nested objects and array item objects (authentication & attachments)", () => {
      const nestedSchema: JsonSchemaObject = {
        type: "object",
        additionalProperties: false,
        properties: {
          to: { type: "array", items: { type: "string" } },
          authentication: {
            type: "object",
            additionalProperties: true,
            properties: {
              schemes: {
                type: "array",
                items: { type: "string", enum: ["Bearer", "Basic"] },
              },
              credentials: { type: "string" },
            },
            required: ["schemes"],
          },
          attachments: {
            type: "array",
            items: {
              type: "object",
              additionalProperties: true,
              properties: {
                filename: { type: "string", minLength: 1, maxLength: 64 },
                contentType: { type: "string" },
                disposition: { type: "string", enum: ["attachment", "inline"] },
              },
              required: ["filename"],
            },
          },
        },
        required: ["to"],
      };

      const strict = toOpenAiStrictSchema(nestedSchema);
      assertStrictObjectInvariants(strict, nestedSchema, "nested");

      expect(strict.required).toEqual(["to", "authentication", "attachments"]);
      expect(strict.properties.to.type).toBe("array");

      const auth = strict.properties.authentication;
      expect(auth.type).toEqual(["object", "null"]);
      expect(auth.additionalProperties).toBe(false);
      expect(auth.required).toEqual(["schemes", "credentials"]);
      expect(auth.properties?.schemes.type).toBe("array");
      expect(auth.properties?.credentials.type).toEqual(["string", "null"]);

      const attachments = strict.properties.attachments;
      expect(attachments.type).toEqual(["array", "null"]);
      expect(attachments.items?.type).toBe("object");
      expect(attachments.items?.additionalProperties).toBe(false);
      expect(attachments.items?.required).toEqual(["filename", "contentType", "disposition"]);
      expect(attachments.items?.properties?.filename.type).toBe("string");
      expect(attachments.items?.properties?.contentType.type).toEqual(["string", "null"]);
      expect(attachments.items?.properties?.disposition.type).toEqual(["string", "null"]);
      expect(attachments.items?.properties?.disposition.enum).toEqual([
        "attachment",
        "inline",
        null,
      ]);
    });

    it("emits non-strict schemas by default and strict schemas when strict: true", () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({ client, preset: "email" });

      const nonStrict = toOpenAiFunctionTools(toolkit);
      const sendDefault = nonStrict.find((t) => t.function.name === "send_email")!;
      expect(sendDefault.type).toBe("function");
      expect(sendDefault.function.strict).toBe(false);
      expect(sendDefault.function.parameters.required).toEqual(["to"]);
      expect(sendDefault.function.parameters.properties.subject.type).toBe("string");

      const strictTools = toOpenAiFunctionTools(toolkit, { strict: true });
      const sendStrict = strictTools.find((t) => t.function.name === "send_email")!;
      expect(sendStrict.function.strict).toBe(true);
      expect(sendStrict.function.parameters.additionalProperties).toBe(false);
      expect(sendStrict.function.parameters.required).toEqual(
        Object.keys(sendStrict.function.parameters.properties),
      );
      expect(sendStrict.function.parameters.properties.subject.type).toEqual(["string", "null"]);
      expect(sendStrict.function.parameters.properties.headers.additionalProperties).toBe(false);
      expect(sendStrict.function.parameters.properties.headers.type).toEqual(["object", "null"]);
    });

    it("handleOpenAiToolCall parses JSON arguments, handles invalid JSON, and strips null optionals when strict: true", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "full",
        defaultInboxId: "inb_1",
      });

      // Valid JSON call
      const okMsg = await handleOpenAiToolCall(toolkit, {
        id: "call_1",
        type: "function",
        function: {
          name: "list_threads",
          arguments: JSON.stringify({ limit: 10 }),
        },
      });
      expect(okMsg.role).toBe("tool");
      expect(okMsg.tool_call_id).toBe("call_1");
      expect(JSON.parse(okMsg.content)).toMatchObject({
        ok: true,
        tool: "list_threads",
      });

      // Invalid JSON returns structured error without throwing
      const badJsonMsg = await handleOpenAiToolCall(toolkit, {
        id: "call_bad",
        type: "function",
        function: {
          name: "list_threads",
          arguments: "{not-valid-json",
        },
      });
      expect(badJsonMsg.role).toBe("tool");
      expect(badJsonMsg.tool_call_id).toBe("call_bad");
      const badPayload = JSON.parse(badJsonMsg.content);
      expect(badPayload.ok).toBe(false);
      expect(badPayload.error.code).toBe("invalid_arguments");

      // Strict mode strips null optional fields (including nested optional fields inside parts)
      const strictCall = {
        id: "call_strict",
        type: "function" as const,
        function: {
          name: "send_a2a_message",
          arguments: JSON.stringify({
            handle: "billing-agent",
            text: null,
            parts: [
              {
                text: "Hello peer",
                raw: null,
                url: null,
                mediaType: null,
                filename: null,
                data: null,
                metadata: null,
              },
            ],
            messageId: null,
            taskId: null,
            contextId: null,
            historyLength: null,
            metadata: null,
            callerHandle: null,
          }),
        },
      };

      // Non-strict rejects null on non-nullable optional fields
      const nonStrictRes = await handleOpenAiToolCall(toolkit, strictCall);
      expect(JSON.parse(nonStrictRes.content).ok).toBe(false);

      // Strict strips null optionals and succeeds
      const strictRes = await handleOpenAiToolCall(toolkit, strictCall, { strict: true });
      const strictParsed = JSON.parse(strictRes.content);
      expect(strictParsed.ok).toBe(true);
      expect(client.a2A.sendTask).toHaveBeenCalledTimes(1);

      // Required field set to null is STILL rejected even in strict mode
      const nullRequiredRes = await handleOpenAiToolCall(
        toolkit,
        {
          id: "call_req_null",
          type: "function",
          function: {
            name: "send_a2a_message",
            arguments: JSON.stringify({ handle: null, text: "hi" }),
          },
        },
        { strict: true },
      );
      expect(JSON.parse(nullRequiredRes.content)).toMatchObject({
        ok: false,
        error: { code: "invalid_arguments" },
      });
    });

    it("toOpenAiAgentsTools produces FunctionTool-compatible objects, supports strict mode & toolFactory", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "email",
        defaultInboxId: "inb_1",
      });

      const strictAgentTools = toOpenAiAgentsTools(toolkit, { strict: true });
      const sendTool = strictAgentTools.find((t) => t.name === "send_email")!;
      expect(sendTool.type).toBe("function");
      expect(sendTool.strict).toBe(true);
      expect(sendTool.parameters.additionalProperties).toBe(false);
      expect(sendTool.parameters.required).toEqual(Object.keys(sendTool.parameters.properties));

      // Invoke using OpenAI Agents SDK 2-arg signature (runContext, jsonInput)
      const rawOutput = await sendTool.invoke(
        { usage: {} },
        JSON.stringify({
          inboxId: null,
          to: ["alice@example.com"],
          cc: null,
          bcc: null,
          replyTo: null,
          subject: "Hello",
          text: "Body",
          html: null,
          headers: null,
          includeSignature: null,
          idempotencyKey: null,
        }),
      );
      expect(JSON.parse(rawOutput)).toMatchObject({ ok: true, tool: "send_email" });
      expect(client.messages.send).toHaveBeenCalledTimes(1);

      // Invalid JSON in invoke returns structured error string
      const invalidOutput = await sendTool.invoke("{broken");
      expect(JSON.parse(invalidOutput)).toMatchObject({
        ok: false,
        tool: "send_email",
        error: { code: "invalid_arguments" },
      });

      // Non-strict toOpenAiAgentsTools rejects null optional fields
      const nonStrictAgentTools = toOpenAiAgentsTools(toolkit);
      const nonStrictSend = nonStrictAgentTools.find((t) => t.name === "send_email")!;
      expect(nonStrictSend.strict).toBe(false);
      const rejectedNull = await nonStrictSend.invoke(
        JSON.stringify({ to: ["alice@example.com"], subject: null }),
      );
      expect(JSON.parse(rejectedNull)).toMatchObject({
        ok: false,
        tool: "send_email",
        error: { code: "invalid_arguments" },
      });

      // Custom toolFactory
      const factory = vi.fn((spec) => ({
        kind: "custom-openai-agent-tool",
        toolName: spec.name,
        strict: spec.strict,
        run: spec.execute,
      }));
      const customTools = toOpenAiAgentsTools(toolkit, { strict: false, toolFactory: factory });
      expect(factory).toHaveBeenCalledTimes(toolkit.getTools().length);
      const customList = customTools.find((t) => t.toolName === "list_inboxes")!;
      expect(customList.strict).toBe(false);
      const runRes = await customList.run({ limit: 3 });
      expect(runRes.ok).toBe(true);
    });
  });

  describe("3. @agentmailer/toolkit/anthropic", () => {
    it("emits Anthropic tool definitions and handles tool_use blocks with is_error on failure", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "email",
        defaultInboxId: "inb_1",
        onBeforeExternalWrite: async () => ({ approved: false, reason: "Needs human review" }),
      });

      const tools = toAnthropicTools(toolkit);
      expect(tools).toHaveLength(23);
      const getThread = tools.find((t) => t.name === "get_thread")!;
      expect(getThread).toEqual({
        name: "get_thread",
        description: toolkit.getTool("get_thread")?.description,
        input_schema: toolkit.getTool("get_thread")?.inputSchema,
      });

      const okBlock = await handleAnthropicToolUse(toolkit, {
        type: "tool_use",
        id: "toolu_1",
        name: "get_thread",
        input: { threadId: "thr_42" },
      });
      expect(okBlock.type).toBe("tool_result");
      expect(okBlock.tool_use_id).toBe("toolu_1");
      expect("is_error" in okBlock).toBe(false);
      expect(JSON.parse(okBlock.content)).toMatchObject({
        ok: true,
        tool: "get_thread",
      });

      const deniedBlock = await handleAnthropicToolUse(toolkit, {
        type: "tool_use",
        id: "toolu_2",
        name: "send_email",
        input: { to: ["bob@example.com"], subject: "Hi", text: "Hello" },
      });
      expect(deniedBlock.type).toBe("tool_result");
      expect(deniedBlock.tool_use_id).toBe("toolu_2");
      expect(deniedBlock.is_error).toBe(true);
      expect(JSON.parse(deniedBlock.content)).toMatchObject({
        ok: false,
        tool: "send_email",
        error: { code: "approval_denied", message: "Needs human review" },
      });
    });
  });

  describe("4. @agentmailer/toolkit/langchain", () => {
    it("produces structural StructuredTool-compatible objects and supports optional toolFactory", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "draft-first",
        defaultInboxId: "inb_1",
      });

      const lcTools = toLangChainTools(toolkit);
      expect(lcTools).toHaveLength(17);

      const createDraft = lcTools.find((t) => t.name === "create_draft")!;
      expect(createDraft.description).toBe(toolkit.getTool("create_draft")?.description);
      expect(createDraft.schema).toEqual(toolkit.getTool("create_draft")?.inputSchema);

      const invokeOut = await createDraft.invoke({
        to: ["alice@example.com"],
        subject: "Draft",
        text: "Review me",
      });
      expect(JSON.parse(invokeOut)).toMatchObject({ ok: true, tool: "create_draft" });

      const callOut = await createDraft.call({
        type: "tool_call",
        id: "lc_1",
        name: "create_draft",
        args: { subject: "From tool_call" },
      } as unknown as Record<string, unknown>);
      expect(JSON.parse(callOut)).toMatchObject({ ok: true, tool: "create_draft" });
      expect(client.drafts.create).toHaveBeenCalledTimes(2);

      // Invalid JSON string returns serialized structured error
      const badLcOut = await createDraft.invoke("{not-json");
      expect(JSON.parse(badLcOut)).toMatchObject({
        ok: false,
        tool: "create_draft",
        error: { code: "invalid_arguments" },
      });

      // Optional toolFactory
      const factory = vi.fn((spec) => ({
        lcKind: "dynamic",
        name: spec.name,
        run: spec.func,
      }));
      const customLc = toLangChainTools(toolkit, { toolFactory: factory });
      expect(factory).toHaveBeenCalledTimes(17);
      const listInboxes = customLc.find((t) => t.name === "list_inboxes")!;
      const res = await listInboxes.run({ limit: 2 });
      expect(JSON.parse(res)).toMatchObject({ ok: true, tool: "list_inboxes" });
    });
  });

  describe("5. @agentmailer/toolkit/mastra", () => {
    it("produces keyed Mastra tools supporting direct args, v0 context wrapper, and createTool factory", async () => {
      const client = createMockClient();
      const toolkit = createAgentMailerToolkit({
        client,
        preset: "read-only",
        defaultInboxId: "inb_1",
      });

      const mastraTools = toMastraTools(toolkit);
      expect(Object.keys(mastraTools)).toEqual(toolkit.getToolNames());

      const listMessages = mastraTools.list_messages;
      expect(listMessages.id).toBe("list_messages");
      expect(listMessages.description).toBe(toolkit.getTool("list_messages")?.description);
      expect(listMessages.inputSchema).toEqual(toolkit.getTool("list_messages")?.inputSchema);

      // Direct args (Mastra v1)
      const directRes = await listMessages.execute({ limit: 7 });
      expect(directRes.ok).toBe(true);
      expect(client.messages.list).toHaveBeenLastCalledWith("inb_1", { limit: 7 });

      // Context-wrapped args (Mastra v0)
      const wrappedRes = await listMessages.execute({ context: { limit: 4, unreadOnly: true } });
      expect(wrappedRes.ok).toBe(true);
      expect(client.messages.list).toHaveBeenLastCalledWith("inb_1", {
        limit: 4,
        unread_only: true,
      });

      // Custom createTool factory
      const createTool = vi.fn((spec) => ({ wrappedByMastra: true, ...spec }));
      const wrappedMap = toMastraTools(toolkit, { createTool });
      expect(createTool).toHaveBeenCalledTimes(13);
      expect(wrappedMap.list_inboxes.wrappedByMastra).toBe(true);
    });
  });

  describe("6. Package exports & compiled dual ESM/CJS dist smoke tests", () => {
    it("declares zero runtime dependencies and all 6 subpath exports in package.json", () => {
      const pkg = JSON.parse(readFileSync(path.join(PKG_ROOT, "package.json"), "utf8")) as {
        dependencies?: Record<string, string>;
        exports: Record<string, unknown>;
      };

      expect(pkg.dependencies).toEqual({});
      for (const subpath of [".", "./ai-sdk", "./openai", "./anthropic", "./langchain", "./mastra"]) {
        expect(pkg.exports[subpath], `missing export ${subpath}`).toBeDefined();
      }
    });

    it("loads all 6 compiled ESM and CJS entrypoints cleanly in Node", async () => {
      const require = createRequire(import.meta.url);
      const client = createMockClient();

      const cjsCore = require(path.join(PKG_ROOT, "dist/cjs/index.js"));
      const cjsAiSdk = require(path.join(PKG_ROOT, "dist/cjs/adapters/ai-sdk.js"));
      const cjsOpenAi = require(path.join(PKG_ROOT, "dist/cjs/adapters/openai.js"));
      const cjsAnthropic = require(path.join(PKG_ROOT, "dist/cjs/adapters/anthropic.js"));
      const cjsLangChain = require(path.join(PKG_ROOT, "dist/cjs/adapters/langchain.js"));
      const cjsMastra = require(path.join(PKG_ROOT, "dist/cjs/adapters/mastra.js"));

      const cjsToolkit = cjsCore.createAgentMailerToolkit({ client });
      expect(Object.keys(cjsAiSdk.toAiSdkTools(cjsToolkit))).toHaveLength(13);
      expect(cjsOpenAi.toOpenAiFunctionTools(cjsToolkit, { strict: true })).toHaveLength(13);
      expect(cjsAnthropic.toAnthropicTools(cjsToolkit)).toHaveLength(13);
      expect(cjsLangChain.toLangChainTools(cjsToolkit)).toHaveLength(13);
      expect(Object.keys(cjsMastra.toMastraTools(cjsToolkit))).toHaveLength(13);

      const esmCore = await import(pathToFileURL(path.join(PKG_ROOT, "dist/esm/index.mjs")).href);
      const esmAiSdk = await import(
        pathToFileURL(path.join(PKG_ROOT, "dist/esm/adapters/ai-sdk.mjs")).href
      );
      const esmOpenAi = await import(
        pathToFileURL(path.join(PKG_ROOT, "dist/esm/adapters/openai.mjs")).href
      );
      const esmAnthropic = await import(
        pathToFileURL(path.join(PKG_ROOT, "dist/esm/adapters/anthropic.mjs")).href
      );
      const esmLangChain = await import(
        pathToFileURL(path.join(PKG_ROOT, "dist/esm/adapters/langchain.mjs")).href
      );
      const esmMastra = await import(
        pathToFileURL(path.join(PKG_ROOT, "dist/esm/adapters/mastra.mjs")).href
      );

      const esmToolkit = esmCore.createAgentMailerToolkit({ client });
      expect(Object.keys(esmAiSdk.toAiSdkTools(esmToolkit))).toHaveLength(13);
      expect(esmOpenAi.toOpenAiFunctionTools(esmToolkit, { strict: true })).toHaveLength(13);
      expect(esmAnthropic.toAnthropicTools(esmToolkit)).toHaveLength(13);
      expect(esmLangChain.toLangChainTools(esmToolkit)).toHaveLength(13);
      expect(Object.keys(esmMastra.toMastraTools(esmToolkit))).toHaveLength(13);
    });
  });
});
