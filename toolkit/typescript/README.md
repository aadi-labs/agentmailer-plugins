# `@agentmailer/toolkit`

Official TypeScript Agent Framework Toolkit for [AgentMailer](https://agentmailer.ai) — covering Email, Draft Approval, AI Smart Labels, Deliverability/Suppressions, Contacts/Peer Routing, and A2A 1.0 with built-in safety presets, inbox scope locking, automatic idempotency, and human-approval hooks.

Zero heavy framework dependencies: bring your own `@agentmailer/sdk` and only import the adapter subpath you use.

## Install

```bash
npm install @agentmailer/sdk @agentmailer/toolkit
```

## Quick Start

```ts
import { createAgentMailerToolkit } from "@agentmailer/toolkit";

const toolkit = createAgentMailerToolkit({
  apiKey: process.env.AGENTMAILER_API_KEY,
  preset: "draft-first", // "read-only" (default) | "draft-first" | "email" | "a2a" | "full"
  defaultInboxId: "inb_01...",
  lockInbox: true, // Prevents the model from targeting any other inbox
  callerHandle: "support-agent",
  onBeforeExternalWrite: async ({ toolName, arguments: args }) => {
    // Gate outbound email, suppressions, and A2A writes in your host runtime
    return { approved: true };
  },
});
```

## Safety Presets

| Preset | Tools | Scope |
|---|---|---|
| `read-only` *(default)* | 13 | Inboxes, threads, messages, Smart Labels, deliverability, suppressions, contacts, peer resolution, A2A Agent Cards & tasks (zero mutations) |
| `draft-first` | 17 | `read-only` + reversible private writes (`create_draft`, `update_draft`, `update_thread_state`, `update_thread_labels`) |
| `email` | 23 | `draft-first` + read-only `preview_smart_label` dry-run, outbound email (`send_email`, `reply_to_message`, `forward_message`, `send_draft`), and suppression writes (`create_suppression`) |
| `a2a` | 11 | A2A/peer read tools + `send_a2a_message` (locked to `SendMessage`), `update_a2a_task`, `call_external_a2a_agent`, `create_a2a_push_config`, `link_thread_to_a2a_context` |
| `full` | 28 | Union of all 28 non-destructive tools (excludes destructive deletes by design) |

Use `includeTools` (additive on top of `preset`) and `excludeTools` (subtractive) for fine-grained control.

## Safety Guardrails

- **Strict JSON Schema 2020-12 validation:** Rejects unknown keys (`additionalProperties: false`), invalid types/enums, and out-of-range values before touching the SDK.
- **Inbox scope locking (`lockInbox: true`):** Locks required-inbox tools, pins optional-inbox tools (`list_smart_labels`, `preview_smart_label`, `get_deliverability_summary`, `resolve_peer`), and verifies thread ownership before thread-ID-only mutations (`update_thread_labels`, `link_thread_to_a2a_context`).
- **Automatic idempotency:** Injects UUIDv4 `idempotencyKey` (for email/draft sends) and `messageId` (for A2A sends/updates) when omitted while preserving caller-supplied values for retries.
- **Approval hook (`onBeforeExternalWrite`):** Runs before any `external_write` tool executes; returning `{ approved: false, reason }` blocks the call with `approval_denied`.
- **Credential redaction:** Strips API keys, `Bearer`/`Basic`/`Token` credentials, per-call A2A credentials, and auth headers from error messages.

## Framework Adapters

### Vercel AI SDK (`@agentmailer/toolkit/ai-sdk`)

Defaults to AI SDK v5 (`inputSchema`). Pass `version: 4` for AI SDK v4 (`parameters`), and optionally pass `jsonSchema` from `"ai"`.

```ts
import { generateText, jsonSchema } from "ai";
import { createAgentMailerToolkit } from "@agentmailer/toolkit";
import { toAiSdkTools } from "@agentmailer/toolkit/ai-sdk";

const toolkit = createAgentMailerToolkit({
  apiKey: process.env.AGENTMAILER_API_KEY,
  preset: "draft-first",
  defaultInboxId: "inb_01...",
  lockInbox: true,
});

// AI SDK v5 (default)
const tools = toAiSdkTools(toolkit, { jsonSchema });

// AI SDK v4
const v4Tools = toAiSdkTools(toolkit, { version: 4, jsonSchema });
```

### OpenAI Chat Completions & Agents SDK (`@agentmailer/toolkit/openai`)

Defaults to `strict: false`. Enable `strict: true` to recursively transform every object and array item schema for OpenAI Structured Outputs (all properties required, optional properties nullable, `additionalProperties: false` everywhere). Pass `{ strict: true }` to `handleOpenAiToolCall` so `null` optional values sent by strict mode are stripped cleanly before validation.

```ts
import OpenAI from "openai";
import { createAgentMailerToolkit } from "@agentmailer/toolkit";
import {
  handleOpenAiToolCall,
  toOpenAiAgentsTools,
  toOpenAiFunctionTools,
} from "@agentmailer/toolkit/openai";

const toolkit = createAgentMailerToolkit({
  apiKey: process.env.AGENTMAILER_API_KEY,
  preset: "email",
  defaultInboxId: "inb_01...",
});

// Chat Completions API (strict mode opt-in)
const tools = toOpenAiFunctionTools(toolkit, { strict: true });

// Inside your tool_calls loop:
// const toolMessage = await handleOpenAiToolCall(toolkit, toolCall, { strict: true });

// OpenAI Agents SDK (structural FunctionTools or pass `toolFactory: tool` from "@openai/agents")
const agentTools = toOpenAiAgentsTools(toolkit, { strict: true });
```

### Anthropic Messages API (`@agentmailer/toolkit/anthropic`)

```ts
import { createAgentMailerToolkit } from "@agentmailer/toolkit";
import { handleAnthropicToolUse, toAnthropicTools } from "@agentmailer/toolkit/anthropic";

const toolkit = createAgentMailerToolkit({
  apiKey: process.env.AGENTMAILER_API_KEY,
  preset: "draft-first",
  defaultInboxId: "inb_01...",
});

const tools = toAnthropicTools(toolkit);

// Inside your tool_use response loop:
// const toolResultBlock = await handleAnthropicToolUse(toolkit, toolUseBlock);
```

### LangChain / LangGraph (`@agentmailer/toolkit/langchain`)

Returns structural `StructuredTool`-compatible objects (`name`, `description`, `schema`, `invoke`, `call`) with zero runtime dependency on `@langchain/core`, or accepts an optional `toolFactory` to instantiate `DynamicStructuredTool` / `tool(...)`.

```ts
import { createAgentMailerToolkit } from "@agentmailer/toolkit";
import { toLangChainTools } from "@agentmailer/toolkit/langchain";

const toolkit = createAgentMailerToolkit({
  apiKey: process.env.AGENTMAILER_API_KEY,
  preset: "read-only",
  defaultInboxId: "inb_01...",
});

const tools = toLangChainTools(toolkit);

// Or wrap with @langchain/core/tools:
// import { DynamicStructuredTool } from "@langchain/core/tools";
// const lcTools = toLangChainTools(toolkit, {
//   toolFactory: (spec) => new DynamicStructuredTool(spec),
// });
```

### Mastra (`@agentmailer/toolkit/mastra`)

Returns a keyed map `{ [toolName]: { id, description, inputSchema, execute } }`, supporting both Mastra v1 direct arguments and Mastra v0 `{ context }` execution payloads, plus an optional `createTool` factory.

```ts
import { createAgentMailerToolkit } from "@agentmailer/toolkit";
import { toMastraTools } from "@agentmailer/toolkit/mastra";

const toolkit = createAgentMailerToolkit({
  apiKey: process.env.AGENTMAILER_API_KEY,
  preset: "draft-first",
  defaultInboxId: "inb_01...",
});

const tools = toMastraTools(toolkit);

// Or pass `createTool` from "@mastra/core/tools":
// const mastraTools = toMastraTools(toolkit, { createTool });
```

## Subpath Exports

- `@agentmailer/toolkit` — `AgentMailerToolkit`, `createAgentMailerToolkit`, `TOOL_DEFINITIONS`, `TOOL_PRESETS`, `validateToolArguments`, `redactSecrets`
- `@agentmailer/toolkit/ai-sdk` — `toAiSdkTools`
- `@agentmailer/toolkit/openai` — `toOpenAiStrictSchema`, `toOpenAiFunctionTools`, `handleOpenAiToolCall`, `toOpenAiAgentsTools`
- `@agentmailer/toolkit/anthropic` — `toAnthropicTools`, `handleAnthropicToolUse`
- `@agentmailer/toolkit/langchain` — `toLangChainTools`
- `@agentmailer/toolkit/mastra` — `toMastraTools`

## License

MIT
