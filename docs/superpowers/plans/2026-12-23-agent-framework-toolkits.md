# AgentMailer Official Agent Framework Toolkits Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ship official dual-language Agent Framework Toolkits — `@agentmailer/toolkit` (TypeScript, `toolkit/typescript`) and `agentmailer-toolkit` (Python, `toolkit/python`) — exposing 28 canonical Email, Smart Labels, Deliverability/Suppressions, Contacts/Peers, and A2A 1.0 tools across 5 safety presets with zero mandatory framework bloat, full framework adapters, and refreshed skills & Fern docs.

**Architecture:** A single checked-in `toolkit/tool-manifest.json` freezes all 28 flat camelCase tool schemas, safety tiers (`read | private_write | external_write`), and 5 presets (`read-only`, `draft-first`, `email`, `a2a`, `full`) verified 1:1 by both TS and Python tests. Both packages implement an identical 5-step safety pipeline (preset/allowlist check → strict JSON Schema 2020-12 validation → `lockInbox` + optional-inbox pinning + thread-ownership verification → `onBeforeExternalWrite` human-approval hook → SDK execution with auto-UUID `idempotencyKey`/`messageId` & secret redaction) and expose zero-bloat framework adapters (TS: Vercel AI SDK v5/v4, OpenAI Chat/Responses/Agents, Anthropic, LangChain, Mastra; Python: OpenAI/Agents, Anthropic, LangChain, PydanticAI, CrewAI).

**Tech Stack:** TypeScript 5.9 (dual ESM/CJS, Vitest 4), Python `>=3.10` (stdlib `unittest` + optional extras), `@agentmailer/sdk` / `agentmailer`, pnpm 11 workspaces, Fern docs.

**Spec:** `docs/superpowers/specs/2026-12-23-agent-framework-toolkits-design.md`

## Global Constraints

- **Isolated worktree:** Execute in `/Users/sayan/Projects/aadi-labs/agentmailer-plugins/.worktrees/agent-framework-toolkits` on branch `feat/agent-framework-toolkits`.
- **Zero Fern-SDK clobbering:** Never place toolkit source files inside `sdk/typescript/` or `sdk/python/`.
- **Zero heavy transitive framework deps:** Neither `toolkit/typescript` nor `toolkit/python` may add `ai`, `@openai/agents`, `@langchain/core`, `mastra`, `crewai`, `pydantic-ai`, or `anthropic` as mandatory runtime dependencies. TS uses `peerDependencies: { "@agentmailer/sdk": ">=0.1.0" }` + `devDependencies: { "@agentmailer/sdk": "workspace:*" }`; Python lazy-imports `agentmailer` and optional framework packages so `python3 -m unittest` runs cleanly with zero third-party packages installed.
- **Air-tight `lockInbox: true`:** When `lockInbox: true` and `defaultInboxId` is set: (a) required-inbox tools default to `defaultInboxId` and reject overrides with `inbox_scope_violation`; (b) optional-inbox tools (`list_smart_labels`, `preview_smart_label`, `get_deliverability_summary`, `resolve_peer`) pin `inboxId = defaultInboxId` and reject overrides with `inbox_scope_violation`; (c) thread-ID-only mutations (`update_thread_labels`, `link_thread_to_a2a_context`) verify ownership via `threads.get(defaultInboxId, threadId)` first and reject mismatches/not-found with `inbox_scope_violation`.
- **Narrow `send_a2a_message`:** Locked strictly to `method: "SendMessage"`, `jsonrpc: "2.0"`, `A2A-Version: "1.0"`, `role: "ROLE_USER"` — never accepts raw JSON-RPC `method`/`params`.
- **Auto-idempotency & `messageId`:** Generate UUIDv4 when omitted for `send_email`, `reply_to_message`, `forward_message`, `send_draft` (`idempotencyKey`) and `send_a2a_message`, `call_external_a2a_agent`, `update_a2a_task` (when message content is supplied) (`messageId`), always preserving caller-supplied values.
- **Zero secret leakage & vendor neutrality:** Redact `Authorization`, `x-api-key`, `Bearer ...`, `am_...`, `sk-...`, and `whsec_...` tokens from all caught error strings; zero backend vendor names (`WorkOS`, `Svix`, `Amazon SES`, `AWS SES`, `PlanetScale`, `Stalwart`, `PostHog`, `Cloudflare Durable`, `Vercel-hosted`, `gpt-6-luna`) in any docs, comments, READMEs, or tool descriptions (`tests/test_skills_tooling.py` must pass).
- **Ordered cross-repo skill sync:** Commit/merge `agentmailer-plugins` FIRST, and ONLY AFTER merging to `main` run `corepack pnpm generate:mcp-skills` in `../agent-mailer`.
- **Commits & CI:** Always commit with `git commit --no-gpg-sign`; run Vitest with `CI=1` (prevents watch mode).

## Review Focus

1. **`lockInbox: true` bypass via optional-inbox or thread-ID-only tools:** An attacker-controlled prompt passing `inboxId: "inb_other"` to `get_deliverability_summary`/`resolve_peer`/`list_smart_labels`/`preview_smart_label`, or passing another inbox's `threadId` to `update_thread_labels`/`link_thread_to_a2a_context`, must be blocked with `inbox_scope_violation` before any mutation executes. *(Pinned in Task 1 & Task 3 tests.)*
2. **SDK parameter-shape drift between flat camelCase toolkit args and generated TS/Python SDKs:** Generated TS SDK mixes `body` wrappers (`messages.send`), `Idempotency-Key` / `AgentMailer-Identity` headers, and `snake_case` query params (`page_token`, `thread_id`, `unread_only`, `starred_only`, `include_archived`), while Python SDK uses snake_case kwargs (`idempotency_key`, `agent_mailer_identity`, `page_token`, etc.). Handlers must match exact generated SDK signatures 100%. *(Pinned in Task 1 & Task 3 tests.)*
3. **OpenAI `strict: true` schema transformation & nested objects/arrays:** `toOpenAiStrictSchema` / `to_openai_strict_schema` must recursively transform nested object schemas (e.g. `authentication` in `create_a2a_push_config`, `attachments` items in `send_email`), list EVERY property in `required`, make optional properties nullable without corrupting enums/arrays, and strip `null` optional values cleanly before strict schema validation in `handleOpenAiToolCall` / `execute`! *(Pinned in Task 2 & Task 3 tests.)*
4. **Python sync `execute()` vs async `aexecute()` with sync/async approval hooks and clients:** Calling sync `execute()` with an async `on_before_external_write` hook must fail clearly (never silently treat an unawaited coroutine object as truthy `approved`!), and `aexecute()` must work with both `async_client` (native await) and sync-only `client` (`asyncio.to_thread`). *(Pinned in Task 3 tests.)*
5. **Credential redaction on SDK error objects & secret-scanner hygiene:** Caught SDK errors containing `Bearer <token>`, `x-api-key: am_live_...`, or raw `apiKey` passed to the toolkit must be redacted in returned `{ ok: false, error: { message } }`, and test fixtures must never trip `scripts/validate.py`'s secret scanner. *(Pinned in Task 1, Task 3 & Task 4 tests.)*

---

### Task 1: Canonical `toolkit/tool-manifest.json` & TypeScript `@agentmailer/toolkit` Core

**Files:**
- Modify: `pnpm-workspace.yaml`, `pnpm-lock.yaml`
- Create: `toolkit/tool-manifest.json`
- Create: `toolkit/typescript/package.json`, `toolkit/typescript/tsconfig.json`, `toolkit/typescript/tsconfig.cjs.json`, `toolkit/typescript/tsconfig.esm.json`, `toolkit/typescript/vitest.config.ts`
- Create: `toolkit/typescript/src/types.ts`, `toolkit/typescript/src/schema-validator.ts`, `toolkit/typescript/src/definitions.ts`, `toolkit/typescript/src/handlers-email.ts`, `toolkit/typescript/src/handlers-a2a.ts`, `toolkit/typescript/src/toolkit.ts`, `toolkit/typescript/src/index.ts`
- Create: `toolkit/typescript/tests/toolkit.test.ts`

**Interfaces:**
- Consumes: Exact generated `@agentmailer/sdk` resource client methods in `sdk/typescript/src/api/resources/*/client/Client.ts` (inspect every called method before writing handlers!).
- Produces:
  - `toolkit/tool-manifest.json`: canonical JSON manifest of all 28 tools (`name`, `description`, `safetyTier`, `presets`, `inputSchema`).
  - `@agentmailer/toolkit`: `AgentMailerToolkit`, `createAgentMailerToolkit`, `TOOL_PRESETS`, `TOOL_DEFINITIONS`, `validateToolArguments`, `redactSecrets`, and TypeScript types (`ToolkitOptions`, `ToolkitPreset`, `ToolkitTool`, `ToolSafetyTier`, `ApprovalDecision`, `ExternalWriteApprovalRequest`, `ToolExecutionResult`, `JsonSchemaObject`, `AgentMailerClientLike`).

- [ ] **Step 1: Inspect exact generated TS SDK method signatures for all 28 tools and write `toolkit/tool-manifest.json` + failing `toolkit/typescript/tests/toolkit.test.ts`**

Test in `toolkit.test.ts`:
1. Preset membership (`read-only` = 13 default, `draft-first` = 17, `email` = 23, `a2a` = 11, `full` = 28), `includeTools` / `excludeTools`, rejection of unknown/disallowed tools (`tool_not_allowed`).
2. `TOOL_DEFINITIONS` matches `toolkit/tool-manifest.json` 100% (names, presets, safety tiers, `inputSchema`).
3. Strict JSON Schema validator rejects unknown properties (`additionalProperties: false`), missing required keys, wrong types/enums/bounds, and strips `null` optional values cleanly only when `stripNullOptionals` is requested (Review Focus #3).
4. `lockInbox: true` with `defaultInboxId`: (a) injects `defaultInboxId` on required-inbox tools and rejects different `inboxId` with `inbox_scope_violation`; (b) pins `defaultInboxId` on all 4 optional-inbox tools (`list_smart_labels`, `preview_smart_label`, `get_deliverability_summary`, `resolve_peer`) and rejects overrides; (c) verifies ownership via `threads.get(defaultInboxId, threadId)` on `update_thread_labels` and `link_thread_to_a2a_context` and returns `inbox_scope_violation` if `threads.get` throws/mismatches (Review Focus #1).
5. `send_a2a_message` always sends `method: "SendMessage"`, `jsonrpc: "2.0"`, `A2A-Version: "1.0"`, `role: "ROLE_USER"` and rejects raw `method`/`params` fields.
6. Auto-UUID `idempotencyKey` on `send_email`/`reply_to_message`/`forward_message`/`send_draft` and auto-UUID `messageId` on `send_a2a_message`/`call_external_a2a_agent`/`update_a2a_task` (preserving caller-supplied values).
7. `onBeforeExternalWrite` hook runs on every `external_write` tool (never on `read` or `private_write`), blocks execution with `approval_denied` when `{ approved: false }`, allows when `{ approved: true }`.
8. All 28 tool handlers invoke exact mocked `@agentmailer/sdk` methods with exact casing/nesting (`body`, `Idempotency-Key`, `AgentMailer-Identity`, `page_token`, etc.) (Review Focus #2).
9. Caught SDK errors containing `Bearer <token>` / `x-api-key` / `am_live_...` are redacted in returned `{ ok: false, error: { message } }` (Review Focus #5).

- [ ] **Step 2: Run failing tests**

Run: `CI=1 pnpm --filter @agentmailer/toolkit test`
Expected: FAIL.

- [ ] **Step 3: Implement `toolkit/tool-manifest.json` and `toolkit/typescript/src/*` core**

Add `toolkit/typescript` to `pnpm-workspace.yaml`, run `pnpm install` so workspace links & `pnpm-lock.yaml` stay clean (zero new external npm packages added beyond existing workspace devDeps!). Implement dual CJS/ESM `tsconfig` files matching `sdk/typescript` (`rename-to-esm-files` or `package.json` `exports` with `.js` / `.mjs`).

- [ ] **Step 4: Build `@agentmailer/sdk` + `@agentmailer/toolkit` and run tests**

Run: `pnpm --filter @agentmailer/sdk build && pnpm --filter @agentmailer/toolkit build && CI=1 pnpm --filter @agentmailer/toolkit test`
Expected: 100% PASS, 0 TypeScript errors.

- [ ] **Step 5: Commit**

```bash
git add pnpm-workspace.yaml pnpm-lock.yaml toolkit/tool-manifest.json toolkit/typescript/
git commit --no-gpg-sign -m "feat(toolkit-ts): add canonical 28-tool manifest and @agentmailer/toolkit TypeScript core"
```

---

### Task 2: TypeScript Framework Adapters (`ai-sdk`, `openai`, `anthropic`, `langchain`, `mastra`) & Package README

**Files:**
- Create: `toolkit/typescript/src/adapters/ai-sdk.ts`
- Create: `toolkit/typescript/src/adapters/openai.ts`
- Create: `toolkit/typescript/src/adapters/anthropic.ts`
- Create: `toolkit/typescript/src/adapters/langchain.ts`
- Create: `toolkit/typescript/src/adapters/mastra.ts`
- Create: `toolkit/typescript/tests/adapters.test.ts`
- Create: `toolkit/typescript/README.md`
- Modify: `toolkit/typescript/package.json` (verify all 6 subpath `exports`: `.`, `./ai-sdk`, `./openai`, `./anthropic`, `./langchain`, `./mastra`)

**Interfaces:**
- Consumes: Task 1 `AgentMailerToolkit`, `ToolkitTool`, `ToolExecutionResult`, `JsonSchemaObject`.
- Produces:
  - `@agentmailer/toolkit/ai-sdk`: `toAiSdkTools(toolkit, options?: { version?: 4 | 5; jsonSchema?: (schema: JsonSchemaObject) => unknown })`
  - `@agentmailer/toolkit/openai`: `toOpenAiStrictSchema(schema)`, `toOpenAiFunctionTools(toolkit, options?: { strict?: boolean })`, `handleOpenAiToolCall(toolkit, call)`, `toOpenAiAgentsTools(toolkit, options?: { strict?: boolean; toolFactory?: ... })`
  - `@agentmailer/toolkit/anthropic`: `toAnthropicTools(toolkit)`, `handleAnthropicToolUse(toolkit, toolUse)`
  - `@agentmailer/toolkit/langchain`: `toLangChainTools(toolkit, options?: { toolFactory?: ... })`
  - `@agentmailer/toolkit/mastra`: `toMastraTools(toolkit, options?: { createTool?: ... })`

- [ ] **Step 1: Write failing tests in `toolkit/typescript/tests/adapters.test.ts`**

Test:
1. `toAiSdkTools`: defaults to v5 (`inputSchema`, no `parameters`), `version: 4` emits `parameters` (no `inputSchema`), optional `jsonSchema` wrapper invoked for every tool, `execute(args)` delegates cleanly through `toolkit.execute`.
2. `toOpenAiStrictSchema` + `toOpenAiFunctionTools` + `handleOpenAiToolCall` + `toOpenAiAgentsTools`:
   - `strict: false` (default) preserves standard optional fields.
   - `strict: true` recursively transforms top-level AND nested objects/arrays (`create_a2a_push_config.authentication`, `send_email.attachments`) so every property is in `required`, optional properties allow `null`, and `additionalProperties: false` holds everywhere (Review Focus #3).
   - `handleOpenAiToolCall` parses JSON string arguments (returning structured error on invalid JSON), strips `null` values for optional fields when `strict: true` so strict validator succeeds, and returns `{ role: "tool", tool_call_id, content }`.
   - `toOpenAiAgentsTools` produces `{ type: "function", name, description, parameters, strict, invoke }` (and supports optional `toolFactory`).
3. `toAnthropicTools` & `handleAnthropicToolUse`: emits `{ name, description, input_schema }` and returns `{ type: "tool_result", tool_use_id, content, is_error? }`.
4. `toLangChainTools`: structural `{ name, description, schema, invoke, call }` objects execute through `toolkit.execute` (and supports optional `toolFactory`).
5. `toMastraTools`: keyed map `{ [name]: { id, description, inputSchema, execute } }` executes cleanly (and supports optional `createTool` factory).
6. Smoke-test importing compiled ESM & CJS dist subpaths (`dist/esm/...` & `dist/cjs/...`) to verify Node resolution of all 6 exports.

- [ ] **Step 2: Run failing tests**

Run: `CI=1 pnpm --filter @agentmailer/toolkit test`
Expected: FAIL.

- [ ] **Step 3: Implement all 5 adapters and `toolkit/typescript/README.md`**

Keep `README.md` strictly vendor-neutral with concise copy-paste snippets for every adapter.

- [ ] **Step 4: Build dual CJS+ESM and run all `@agentmailer/toolkit` tests**

Run: `pnpm --filter @agentmailer/toolkit build && CI=1 pnpm --filter @agentmailer/toolkit test`
Expected: 100% PASS, 0 errors.

- [ ] **Step 5: Commit**

```bash
git add toolkit/typescript/
git commit --no-gpg-sign -m "feat(toolkit-ts): add Vercel AI SDK, OpenAI, Anthropic, LangChain, and Mastra adapters"
```

---

### Task 3: Python `agentmailer-toolkit` Core & All 5 Framework Adapters (`toolkit/python`)

**Files:**
- Create: `toolkit/python/pyproject.toml`, `toolkit/python/README.md`
- Create: `toolkit/python/src/agentmailer_toolkit/__init__.py`, `types.py`, `validator.py`, `definitions.py`, `handlers_email.py`, `handlers_a2a.py`, `toolkit.py`
- Create: `toolkit/python/src/agentmailer_toolkit/adapters/__init__.py`, `openai.py`, `anthropic.py`, `langchain.py`, `pydantic_ai.py`, `crewai.py`
- Create: `toolkit/python/tests/test_toolkit.py`, `toolkit/python/tests/test_adapters.py`

**Interfaces:**
- Consumes: `toolkit/tool-manifest.json` (1:1 cross-language parity contract) and exact generated Python SDK signatures in `sdk/python/src/agentmailer/*/client.py` (inspect every called method before writing handlers!).
- Produces:
  - `agentmailer_toolkit`: `AgentMailerToolkit`, `ToolkitOptions`, `ToolkitTool`, `ApprovalDecision`, `ExternalWriteApprovalRequest`, `ToolExecutionResult`, `TOOL_PRESETS`, `TOOL_DEFINITIONS`, `validate_tool_arguments`, `redact_secrets`.
  - `agentmailer_toolkit.adapters.{openai,anthropic,langchain,pydantic_ai,crewai}` with exact Pythonic functions (`to_openai_strict_schema`, `to_openai_tools`, `handle_openai_tool_call`, `to_openai_agents_tools`, `to_anthropic_tools`, `handle_anthropic_tool_use`, `to_langchain_tools`, `to_pydantic_ai_tools`, `to_crewai_tools`).

- [ ] **Step 1: Inspect exact generated Python SDK method signatures for all 28 tools and write failing tests in `toolkit/python/tests/test_toolkit.py` and `test_adapters.py`**

Test (zero third-party deps — stdlib `unittest` + `asyncio` only!):
1. Cross-language parity test: loads `toolkit/tool-manifest.json` and asserts 100% equality with Python `TOOL_DEFINITIONS` (all 28 names, presets, safety tiers, and `inputSchema` objects).
2. Presets, `include_tools`/`exclude_tools`, strict JSON Schema validation, full `lock_inbox=True` enforcement across required-inbox, optional-inbox, and thread-ID-only mutations (`threads.get` verification — Review Focus #1), `send_a2a_message` locked to `SendMessage`, auto-UUID `idempotencyKey`/`messageId`, and secret redaction (Review Focus #5).
3. All 28 handlers call exact generated Python SDK sync AND async methods (`client` and `async_client`) with exact snake_case kwargs (Review Focus #2).
4. Sync `execute()` rejects an async `on_before_external_write` hook cleanly (never treats a coroutine object as truthy `approved` — Review Focus #4); `aexecute()` awaits `async_client` natively, falls back to `asyncio.to_thread` when only sync `client` is given, and awaits both sync & async approval hooks!
5. All 5 adapters (`openai` with `strict=False` & `strict=True` recursive transform + null-stripping, `anthropic`, `langchain`, `pydantic_ai`, `crewai`) work cleanly both without optional framework packages installed (fallback wrappers) AND with injected mock framework constructors.

- [ ] **Step 2: Run failing tests**

Run: `PYTHONPATH=toolkit/python/src python3 -m unittest discover -s toolkit/python/tests -v`
Expected: FAIL.

- [ ] **Step 3: Implement `toolkit/python` package, core, handlers, all 5 adapters, and `README.md`**

Ensure `agentmailer` and optional framework imports are strictly lazy (or under `TYPE_CHECKING`) so zero-dep unit tests and runtime startup without unused frameworks work seamlessly. Keep `README.md` vendor-neutral.

- [ ] **Step 4: Run Python unittest suite & syntax compile check**

Run: `python3 -m compileall -q toolkit/python/src toolkit/python/tests && PYTHONPATH=toolkit/python/src python3 -m unittest discover -s toolkit/python/tests -v`
Expected: 100% PASS, 0 errors.

- [ ] **Step 5: Commit**

```bash
git add toolkit/python/
git commit --no-gpg-sign -m "feat(toolkit-py): add agentmailer-toolkit Python package with 28 tools and 5 framework adapters"
```

---

### Task 4: Workspace Scripts, Skills, Fern Docs & Full Validation (`agentmailer-plugins`)

**Files:**
- Modify: `package.json`, `scripts/validate.py`, `README.md`
- Modify: `agentmailer-toolkit/SKILL.md`, `agentmailer-toolkit/references/frameworks.md`
- Modify (generated by scripts): `skills/agentmailer-toolkit/*`, `fern/pages/generated/agentmailer-toolkit/*`, `fern/docs.yml`, `fern/migration-manifest.json`
- Modify: `tests/test_skills_tooling.py`

**Interfaces:**
- Consumes: Task 1–3 `toolkit/tool-manifest.json`, `toolkit/typescript`, `toolkit/python`.
- Produces: Root scripts (`build:toolkit`, `test:toolkit:ts`, `test:toolkit:py`, `test:toolkit`), structural & vendor-neutral validation of `toolkit/*` in `scripts/validate.py` and `tests/test_skills_tooling.py`, updated `agentmailer-toolkit` skill & Fern docs documenting `@agentmailer/toolkit` and `agentmailer-toolkit` presets/adapters.

- [ ] **Step 1: Add failing test in `tests/test_skills_tooling.py`**

Add test asserting:
- `agentmailer-toolkit/SKILL.md` documents `@agentmailer/toolkit`, `agentmailer-toolkit`, all 5 presets (`read-only`, `draft-first`, `email`, `a2a`, `full`), `lockInbox`, `onBeforeExternalWrite`, and all framework adapters (Vercel AI SDK, OpenAI, Anthropic, LangChain, Mastra, PydanticAI, CrewAI).
- `test_public_guidance_does_not_expose_backend_vendors` also scans `toolkit/typescript/README.md`, `toolkit/python/README.md`, and `toolkit/tool-manifest.json`!

- [ ] **Step 2: Run failing test**

Run: `python3 -m unittest tests/test_skills_tooling.py`
Expected: FAIL.

- [ ] **Step 3: Update `package.json`, `scripts/validate.py`, `README.md`, `agentmailer-toolkit/SKILL.md`, `agentmailer-toolkit/references/frameworks.md`, then rebuild skills & Fern docs**

Run: `pnpm skills:build && pnpm docs:build`

- [ ] **Step 4: Run full validation & test suites across `agentmailer-plugins`**

Run: `pnpm build:toolkit && pnpm check && pnpm docs:check && CI=1 pnpm test:typescript && pnpm test:toolkit`
Expected: 100% PASS, 0 errors across skills, validate.py, Fern check, TS SDK (411 tests), TS toolkit, and Python toolkit!

- [ ] **Step 5: Commit**

```bash
git add package.json scripts/validate.py README.md agentmailer-toolkit/ skills/ fern/ tests/test_skills_tooling.py
git commit --no-gpg-sign -m "feat(docs,skills): integrate AgentMailer toolkits into workspace scripts, skills, Fern docs, and validators"
```

> **Post-Merge Cross-Repo Step (after merging `feat/agent-framework-toolkits` into `agentmailer-plugins` `main`):** Run `corepack pnpm generate:mcp-skills && corepack pnpm generate:mcp-skills:check` in `/Users/sayan/Projects/aadi-labs/agent-mailer` so the hosted MCP skill snapshot pins the newly committed `agentmailer-plugins` HEAD SHA.
