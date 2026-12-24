# AgentMailer Official Agent Framework Toolkits (`@agentmailer/toolkit` & `agentmailer-toolkit`)

**Date:** 2026-12-23
**Status:** Approved
**Primary Repository:** `/Users/sayan/Projects/aadi-labs/agentmailer-plugins` (with downstream skill snapshot sync to `/Users/sayan/Projects/aadi-labs/agent-mailer` after `agentmailer-plugins` commit/merge)

---

## 1. Intent & Why

Developers building production AI agents on **Vercel AI SDK, OpenAI Agents SDK, Anthropic Messages API, LangChain/LangGraph, Mastra, PydanticAI, and CrewAI** want one-line drop-in toolkits rather than hand-wiring 20+ JSON schemas, idempotency keys, inbox scope guards, and human-approval hooks around raw REST/SDK calls.

Today `agentmailer-plugins` ships 6 typed SDKs, a Rust CLI, hosted MCP + MCP Apps, and an `agentmailer-toolkit` skill, but **no installable toolkit package** (`toolkit/typescript` or `toolkit/python`), and its LangChain/OpenAI examples call raw `fetch` + SDK methods directly.

This upgrade builds AgentMailer's official dual-language Agent Framework Toolkits — **`@agentmailer/toolkit` (TypeScript)** and **`agentmailer-toolkit` (Python)** — covering the full Email + Draft Approval + AI Smart Labels + Deliverability/Suppressions + Contacts/Peer Routing + A2A 1.0 surface with **safety presets**, **inbox scope locking**, **automatic idempotency**, and **in-process human-approval hooks**, with **zero heavy transitive framework bloat**.

---

## 2. Goals, Non-Goals & Anti-Goals

### Goals
- **Dual-language parity (`toolkit/typescript` + `toolkit/python`):**
  - `toolkit/typescript` (`@agentmailer/toolkit`): ESM + CJS dual build (`dist/esm`, `dist/cjs`, `.d.ts`), zero heavy runtime dependencies (`peerDependencies: { "@agentmailer/sdk": ">=0.1.0" }` + `devDependencies: { "@agentmailer/sdk": "workspace:*" }` for workspace builds/tests under `autoInstallPeers: false`), subpath exports for every framework adapter.
  - `toolkit/python` (`agentmailer-toolkit`): Python `>=3.10`, zero mandatory runtime dependencies beyond `agentmailer` (lazy-imported so stdlib `python3 -m unittest` runs cleanly without `agentmailer` or framework packages installed globally), optional extras (`[openai]`, `[langchain]`, `[pydantic-ai]`, `[crewai]`, `[anthropic]`).
- **28 Canonical Tools with Flat camelCase Arguments & 5 Safety Presets:**
  - All 28 tools expose **flat, LLM-friendly top-level camelCase arguments** (frozen in `toolkit/tool-manifest.json`), with TS and Python handlers translating internally to each SDK's exact casing/nesting (`body`, `page_token` vs `pageToken`, `Idempotency-Key`, `AgentMailer-Identity`).
  - `read-only` (**default**, 13 tools): zero mutations — inbox/thread/message reading, Smart Labels listing, deliverability summary, suppression listing, contact lookup, peer resolution, Agent Card discovery, A2A task listing/inspection.
  - `draft-first` (17 tools): `read-only` + private reversible writes (`create_draft`, `update_draft`, `update_thread_state`, `update_thread_labels`) — never sends outbound email or external A2A calls.
  - `email` (23 tools): `draft-first` + outbound email & deliverability writes (`send_email`, `reply_to_message`, `forward_message`, `send_draft`, `preview_smart_label`, `create_suppression`).
  - `a2a` (11 tools): A2A/peer read tools (`list_inboxes`, `lookup_contacts`, `resolve_peer`, `get_a2a_agent_card`, `list_a2a_tasks`, `get_a2a_task`) + A2A coordination writes (`send_a2a_message`, `update_a2a_task`, `call_external_a2a_agent`, `create_a2a_push_config`, `link_thread_to_a2a_context`).
  - `full` (28 tools): union of all 28 non-destructive tools (excludes destructive deletes such as `delete_inbox`, `delete_message`, `delete_suppression` by design).
  - Fine-grained `includeTools` / `excludeTools` filtering on top of any preset.
- **Built-in Agent Safety Guardrails:**
  - Strict JSON-Schema 2020-12 argument validation (`additionalProperties: false`, required keys, primitive/array/object type checks, enum checks, integer bounds) before calling the SDK — returning structured `{ ok: false, error: { code: "invalid_arguments", message, details } }`.
  - Complete `lockInbox: true` enforcement when `defaultInboxId` is configured:
    - Required-inbox tools (11 tools): default `inboxId` to `defaultInboxId`; reject any differing `inboxId` with `inbox_scope_violation`.
    - Optional-inbox tools (`list_smart_labels`, `preview_smart_label`, `get_deliverability_summary`, `resolve_peer`): automatically pin `inboxId = defaultInboxId` and reject differing overrides with `inbox_scope_violation`.
    - Thread-ID-only mutations (`update_thread_labels`, `link_thread_to_a2a_context`): verify thread ownership via `threads.get(defaultInboxId, threadId)` before executing (rejecting with `inbox_scope_violation` if the thread does not belong to `defaultInboxId`!).
  - Narrow A2A writes: `send_a2a_message` is locked strictly to `method: "SendMessage"` (`A2A-Version: "1.0"`, `jsonrpc: "2.0"`, `role: "ROLE_USER"`, `configuration.historyLength`) — never exposing raw JSON-RPC `method`/`params` so agents cannot invoke `CancelTask` or `DeleteTaskPushNotificationConfig` through it.
  - Automatic UUIDv4 `idempotencyKey` (for `send_email`, `reply_to_message`, `forward_message`, `send_draft`) and `messageId` (for `send_a2a_message`, `call_external_a2a_agent`, and `update_a2a_task` when message text/parts are supplied) whenever omitted, while preserving caller-supplied keys for deterministic retries.
  - Safety tier metadata (`"read" | "private_write" | "external_write"`) on every tool + optional `onBeforeExternalWrite` approval hook returning `{ approved: boolean, reason?: string }` — rejecting unapproved external writes with `{ ok: false, error: { code: "approval_denied", message } }` without calling the SDK.
  - Safe error formatting that redacts `Authorization`, `x-api-key`, `Bearer ...`, and `am_...` credentials from error messages.
- **Zero-Bloat Framework Adapters:**
  - **TypeScript:**
    - `@agentmailer/toolkit` (core `AgentMailerToolkit`, `createAgentMailerToolkit`, `TOOL_PRESETS`, `TOOL_DEFINITIONS`)
    - `@agentmailer/toolkit/ai-sdk` (`toAiSdkTools(toolkit, { version?: 4 | 5, jsonSchema? })` — defaults to Vercel AI SDK **v5** `inputSchema`, with `version: 4` emitting v4 `parameters`)
    - `@agentmailer/toolkit/openai` (`toOpenAiFunctionTools(toolkit, { strict?: boolean })` — defaults to `strict: false` with opt-in `strict: true` nullable/all-required transformer; `handleOpenAiToolCall`; `toOpenAiAgentsTools(toolkit, { strict?, toolFactory? })`)
    - `@agentmailer/toolkit/anthropic` (`toAnthropicTools`, `handleAnthropicToolUse`)
    - `@agentmailer/toolkit/langchain` (`toLangChainTools` — structural `StructuredTool`-compatible objects or optional caller-provided `tool`/`DynamicStructuredTool` factory)
    - `@agentmailer/toolkit/mastra` (`toMastraTools` — Mastra `{ id, description, inputSchema, execute }` map with optional `createTool` factory)
  - **Python:**
    - `agentmailer_toolkit` (single `AgentMailerToolkit` accepting sync `client`, optional `async_client`, or lazy-constructed `api_key`/`base_url`, exposing both sync `execute(...)` and async `aexecute(...)` which awaits `async_client` natively or delegates sync `client` via `asyncio.to_thread`)
    - `agentmailer_toolkit.openai` (`to_openai_tools(..., strict=False)`, `handle_openai_tool_call`, `to_openai_agents_tools`)
    - `agentmailer_toolkit.anthropic` (`to_anthropic_tools`, `handle_anthropic_tool_use`)
    - `agentmailer_toolkit.langchain` (`to_langchain_tools`)
    - `agentmailer_toolkit.pydantic_ai` (`to_pydantic_ai_tools`)
    - `agentmailer_toolkit.crewai` (`to_crewai_tools`)
- **Docs, Skills & Ordered Cross-Repo Sync:**
  - Add `toolkit/typescript` to `agentmailer-plugins/pnpm-workspace.yaml` (never modifying Fern-generated `sdk/typescript/`).
  - Add `pnpm test:toolkit`, `pnpm build:toolkit`, and `scripts/validate.py` checks.
  - Refresh `agentmailer-toolkit/SKILL.md`, `agentmailer-toolkit/references/frameworks.md`, `README.md`, rebuild `skills/` + Fern docs (`pnpm skills:build && pnpm docs:build`), **commit/merge `agentmailer-plugins` first**, and ONLY THEN run `corepack pnpm generate:mcp-skills` in `agent-mailer` so `mcpSkillsSourceRevision` / `pluginRevision` / `artifactUrl` pin the exact committed SHA!

### Non-Goals
- Do **not** publish packages to npm or PyPI (checked-in pre-release packages matching `sdk/*` and `cli/`).
- Do **not** add heavy framework runtimes (`ai`, `@openai/agents`, `@langchain/core`, `mastra`, `crewai`, `pydantic-ai`) as mandatory dependencies.
- Do **not** expose destructive delete tools in default presets.
- Do **not** place toolkit files inside Fern-generated `sdk/typescript/` or `sdk/python/`.

### Anti-Goals
- **Zero credential leakage:** Never include `apiKey`, `Authorization`, or `x-api-key` values in tool descriptions, return payloads, validation errors, or caught SDK error strings.
- **Zero prompt-injection escalation:** Never let `defaultInboxId` be bypassed when `lockInbox: true` (including optional-inbox tools and thread-ID-only mutations), never expose raw JSON-RPC `method` on `send_a2a_message`, and never imply inbound content authorizes external actions.
- **Zero backend vendor names:** Keep all toolkit docs, descriptions, comments, and READMEs strictly vendor-neutral.

---

## 3. Approaches Considered

### Approach 1 (Selected): Dedicated Dual-Language Packages (`toolkit/typescript` + `toolkit/python`)
- **How:** Two standalone packages in `agentmailer-plugins` wrapping the generated TypeScript (`@agentmailer/sdk`) and Python (`agentmailer`) SDKs, with zero mandatory framework deps and structural/optional framework adapters.
- **Pros:** Cleanly decoupled from Fern SDK regeneration; zero dependency bloat; first-class TS + Python parity across all major agent frameworks; built-in safety presets, inbox locking, and approval hooks.
- **Tradeoffs:** Maintains parallel core registries in TS and Python (mitigated by sharing a checked-in `toolkit/tool-manifest.json` parity fixture verified by both TS and Python tests!).

### Approach 2 (Rejected): TypeScript-Only Subpath Inside `@agentmailer/sdk`
- **Why rejected:** Couples toolkit maintenance to Fern's `sdk/typescript` regeneration lifecycle and leaves Python agent frameworks unsupported.

### Approach 3 (Rejected): Thin MCP-Only Adapter Wrappers
- **Why rejected:** Cannot serve server-side API-key runtimes without MCP and cannot run deterministic in-process `onBeforeExternalWrite` approval hooks.

---

## 4. Detailed Architecture & Contracts

### 4.1 Constructor Contracts

- **TypeScript (`AgentMailerToolkit` / `createAgentMailerToolkit`):**
  ```ts
  export interface ToolkitOptions {
    client?: AgentMailerClientLike; // Pre-constructed AgentMailerClient (or mock)
    apiKey?: string;                // Used to lazily construct AgentMailerClient if client omitted
    baseUrl?: string;
    preset?: ToolkitPreset;         // Default: "read-only"
    includeTools?: readonly string[];
    excludeTools?: readonly string[];
    defaultInboxId?: string;
    lockInbox?: boolean;            // Default: false; requires defaultInboxId when true
    defaultPodId?: string;
    callerHandle?: string;
    onBeforeExternalWrite?: (req: ExternalWriteApprovalRequest) => ApprovalDecision | Promise<ApprovalDecision>;
  }
  ```
  *(If neither `client` nor `apiKey` (nor `process.env.AGENTMAILER_API_KEY`) is supplied, constructor throws a clear `Error`.)*
- **Python (`AgentMailerToolkit`):**
  ```python
  @dataclass
  class ToolkitOptions:
      client: Any | None = None        # Pre-constructed sync AgentMailer (or mock)
      async_client: Any | None = None  # Optional AsyncAgentMailer (or async mock)
      api_key: str | None = None       # Lazy-constructs AgentMailer() if no client given
      base_url: str | None = None
      preset: ToolkitPreset = "read-only"
      include_tools: Sequence[str] | None = None
      exclude_tools: Sequence[str] | None = None
      default_inbox_id: str | None = None
      lock_inbox: bool = False
      default_pod_id: str | None = None
      caller_handle: str | None = None
      on_before_external_write: Callable[[ExternalWriteApprovalRequest], Any] | None = None
  ```
  - `execute(name, arguments)` runs synchronously against `client` (raising if `on_before_external_write` returns an awaitable).
  - `aexecute(name, arguments)` awaits `async_client` natively when provided, or runs sync `client` in `asyncio.to_thread(...)`, and supports both sync and async `on_before_external_write` hooks.

### 4.2 Canonical 28-Tool Registry & Presets (Flat camelCase Arguments)

Every tool defines `name`, `description`, `safetyTier` (`"read" | "private_write" | "external_write"`), `inputSchema` (strict JSON Schema 2020-12 with `additionalProperties: false`), and `presets`:

| # | Tool Name | Safety Tier | SDK Call (TS / Python) | Presets |
|---|---|---|---|---|
| 1 | `list_inboxes` | `read` | `inboxes.list` | all 5 |
| 2 | `list_threads` | `read` | `threads.list` | `read-only`, `draft-first`, `email`, `full` |
| 3 | `get_thread` | `read` | `threads.get` | `read-only`, `draft-first`, `email`, `full` |
| 4 | `list_messages` | `read` | `messages.list` | `read-only`, `draft-first`, `email`, `full` |
| 5 | `get_message` | `read` | `messages.get` | `read-only`, `draft-first`, `email`, `full` |
| 6 | `list_smart_labels` | `read` | `smartLabels.list` / `smart_labels.list` | `read-only`, `draft-first`, `email`, `full` |
| 7 | `get_deliverability_summary` | `read` | `deliverability.summary` | `read-only`, `draft-first`, `email`, `full` |
| 8 | `list_suppressions` | `read` | `suppressions.list` | `read-only`, `draft-first`, `email`, `full` |
| 9 | `lookup_contacts` | `read` | `contacts.lookup` | all 5 |
| 10 | `resolve_peer` | `read` | `peers.resolve` | all 5 |
| 11 | `get_a2a_agent_card` | `read` | `a2A.getAgentCard` / `a2a.get_agent_card` | all 5 |
| 12 | `list_a2a_tasks` | `read` | `a2A.listTasks` / `a2a.list_tasks` | all 5 |
| 13 | `get_a2a_task` | `read` | `a2A.getTask` / `a2a.get_task` | all 5 |
| 14 | `create_draft` | `private_write` | `drafts.create` | `draft-first`, `email`, `full` |
| 15 | `update_draft` | `private_write` | `drafts.update` | `draft-first`, `email`, `full` |
| 16 | `update_thread_state` | `private_write` | `threads.updateState` / `threads.update_state` | `draft-first`, `email`, `full` |
| 17 | `update_thread_labels` | `private_write` | `labels.updateThread` / `labels.update_thread` | `draft-first`, `email`, `full` |
| 18 | `send_email` | `external_write` | `messages.send` | `email`, `full` |
| 19 | `reply_to_message` | `external_write` | `messages.reply` | `email`, `full` |
| 20 | `forward_message` | `external_write` | `messages.forward` | `email`, `full` |
| 21 | `send_draft` | `external_write` | `drafts.send` | `email`, `full` |
| 22 | `preview_smart_label` | `read` | `smartLabels.preview` / `smart_labels.preview` | `email`, `full` |
| 23 | `create_suppression` | `external_write` | `suppressions.create` | `email`, `full` |
| 24 | `send_a2a_message` | `external_write` | `a2A.sendTask` / `a2a.send_task` (locked to `SendMessage`) | `a2a`, `full` |
| 25 | `update_a2a_task` | `external_write` | `a2A.updateTask` / `a2a.update_task` | `a2a`, `full` |
| 26 | `call_external_a2a_agent` | `external_write` | `a2A.callExternal` / `a2a.call_external` | `a2a`, `full` |
| 27 | `create_a2a_push_config` | `external_write` | `a2A.createPushConfig` / `a2a.create_push_config` | `a2a`, `full` |
| 28 | `link_thread_to_a2a_context` | `private_write` | `conversationLinks.create` / `conversation_links.create` | `a2a`, `full` |

### 4.3 Execution Envelope & Safety Pipeline

Every tool invocation runs the exact same 5-step pipeline in both TS and Python:
1. **Tool lookup:** Reject unknown or preset-excluded tool names with `{ ok: false, error: { code: "tool_not_allowed", message } }`.
2. **Strict schema validation:** Validate arguments against `tool.inputSchema` (`additionalProperties: false`, types, enums, min/max, required fields). Return `{ ok: false, error: { code: "invalid_arguments", message, details } }`.
3. **Scope resolution & `lockInbox` enforcement:**
   - Required-inbox tools: resolve `inboxId = args.inboxId ?? defaultInboxId`; reject missing `inboxId` (`invalid_arguments`) or differing `inboxId` when `lockInbox: true` (`inbox_scope_violation`).
   - Optional-inbox tools (`list_smart_labels`, `preview_smart_label`, `get_deliverability_summary`, `resolve_peer`): when `lockInbox: true` and `defaultInboxId` is set, reject differing `inboxId` with `inbox_scope_violation` and otherwise force `inboxId = defaultInboxId`.
   - Thread-ID-only mutations (`update_thread_labels`, `link_thread_to_a2a_context`): when `lockInbox: true` and `defaultInboxId` is set, verify the thread belongs to `defaultInboxId` via `threads.get(defaultInboxId, threadId)` (returning `inbox_scope_violation` on mismatch/not-found) before executing the mutation.
   - Identity-scoped tools: default `callerHandle` from `options.callerHandle` and pass `AgentMailer-Identity`.
   - Pod-scoped tools: default `podId` from `options.defaultPodId`.
4. **External-write approval hook:** For `safetyTier === "external_write"`, if `onBeforeExternalWrite` is set, call it with `{ toolName, safetyTier, arguments: resolvedArgs }` and reject with `{ ok: false, error: { code: "approval_denied", message } }` when `!decision.approved`.
5. **SDK execution & safe error normalization:** Inject UUIDv4 `idempotencyKey` (`send_email`, `reply_to_message`, `forward_message`, `send_draft`) or `messageId` (`send_a2a_message`, `call_external_a2a_agent`, and `update_a2a_task` when message content is provided) when omitted; return `{ ok: true, tool, data }` or `{ ok: false, tool, error: { code, statusCode?, message: redactSecrets(message) } }`.

### 4.4 Framework Adapters & Strict Schema Transform

- **TypeScript (`toolkit/typescript`, `@agentmailer/toolkit`):**
  - `src/adapters/ai-sdk.ts` (`@agentmailer/toolkit/ai-sdk`): `toAiSdkTools(toolkit, { version = 5, jsonSchema? })` — emits `{ description, inputSchema, execute }` (v5) or `{ description, parameters, execute }` (v4), wrapping schemas with `jsonSchema(schema)` when provided.
  - `src/adapters/openai.ts` (`@agentmailer/toolkit/openai`): `toOpenAiStrictSchema(schema)` transforms optional properties to nullable + all-required (`additionalProperties: false`); `toOpenAiFunctionTools(toolkit, { strict = false })`; `handleOpenAiToolCall(toolkit, call)`; `toOpenAiAgentsTools(toolkit, { strict = false, toolFactory? })`.
  - `src/adapters/anthropic.ts` (`@agentmailer/toolkit/anthropic`): `toAnthropicTools(toolkit)` + `handleAnthropicToolUse(toolkit, toolUse)`.
  - `src/adapters/langchain.ts` (`@agentmailer/toolkit/langchain`): `toLangChainTools(toolkit, { toolFactory? })` returning structural `StructuredTool`-compatible objects (`name`, `description`, `schema`, `invoke`, `call`) or invoking caller's factory.
  - `src/adapters/mastra.ts` (`@agentmailer/toolkit/mastra`): `toMastraTools(toolkit, { createTool? })` returning `Record<string, MastraTool>` (`id`, `description`, `inputSchema`, `execute`).
- **Python (`toolkit/python`, `agentmailer-toolkit`):**
  - `adapters/openai.py`: `to_openai_strict_schema`, `to_openai_tools(toolkit, strict=False)`, `handle_openai_tool_call`, `to_openai_agents_tools`.
  - `adapters/anthropic.py`: `to_anthropic_tools`, `handle_anthropic_tool_use`.
  - `adapters/langchain.py`: `to_langchain_tools` (uses `langchain_core.tools.StructuredTool` if installed, else lightweight callable tool wrapper).
  - `adapters/pydantic_ai.py`: `to_pydantic_ai_tools` (returns `pydantic_ai.Tool` if installed, else typed callable specs).
  - `adapters/crewai.py`: `to_crewai_tools` (returns CrewAI `BaseTool` subclass if installed, else compatible tool wrapper).

### 4.5 Cross-Language Parity, Workspace Integration & Ordered Sync

- Checked-in `toolkit/tool-manifest.json` freezes all 28 tool names, `safetyTier`, `presets`, and `inputSchema` (including `required` keys & property types). Both TS and Python test suites assert 100% equality with `toolkit/tool-manifest.json`.
- `pnpm-workspace.yaml` adds `toolkit/typescript`; `package.json` adds `build:toolkit`, `test:toolkit:ts`, `test:toolkit:py`, `test:toolkit`; `scripts/validate.py` verifies toolkit manifests, READMEs, and vendor neutrality.
- Refresh `agentmailer-toolkit/SKILL.md`, `agentmailer-toolkit/references/frameworks.md`, and `README.md`, run `pnpm skills:build && pnpm docs:build`, verify and commit/merge `agentmailer-plugins` **first**, and ONLY THEN run `corepack pnpm generate:mcp-skills` in `agent-mailer` against the committed `agentmailer-plugins` HEAD.

---

## 5. Verification Plan

- **TypeScript (`toolkit/typescript`):** `pnpm --filter @agentmailer/sdk build && pnpm --filter @agentmailer/toolkit build` (dual CJS + ESM + `.d.ts`) and `CI=1 pnpm test:toolkit:ts` (all 28 handlers against mocked SDK, all 5 presets, `includeTools`/`excludeTools`, strict schema validation, full `lockInbox` coverage across required/optional/thread-only tools, `send_a2a_message` locked to `SendMessage`, auto-idempotency/`messageId`, `onBeforeExternalWrite` allow/deny, credential redaction, `tool-manifest.json` parity, AI SDK v4 & v5, OpenAI `strict: false` & `strict: true`, Anthropic, LangChain, Mastra).
- **Python (`toolkit/python`):** `python3 -m unittest discover -s toolkit/python/tests -v` (zero external deps required; full parity with TS test coverage including sync `execute` & async `aexecute`, sync & async approval hooks, `tool-manifest.json` parity, and all 5 adapters).
- **Repo-wide & Cross-Repo:** `agentmailer-plugins` `pnpm check && pnpm docs:check && CI=1 pnpm test:typescript && pnpm test:toolkit`; then after commit, `agent-mailer` `corepack pnpm generate:mcp-skills && corepack pnpm generate:mcp-skills:check` + discovery tests green.

---

## 6. What's Left to the Builder

- Exact helper decomposition inside `handlers-email.ts`, `handlers-a2a.ts`, `schema-validator.ts`, and Python equivalents to keep functions small, readable, and strictly typed.
- Exact `tsconfig.cjs.json` / `tsconfig.esm.json` setup matching `sdk/typescript` so dual ESM/CJS exports resolve cleanly in Node 18+, Vitest, and bundlers.
