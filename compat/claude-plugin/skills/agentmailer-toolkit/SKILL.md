---
name: agentmailer-toolkit
description: Add AgentMailer identity, email, AI Smart Labels, deliverability, and A2A 1.0 tools to agent frameworks using @agentmailer/toolkit (TypeScript), agentmailer-toolkit (Python), hosted MCP (with MCP Apps and Skills over MCP), signed webhooks, and replayable realtime events.
---

# AgentMailer toolkit

Use this skill when exposing AgentMailer capabilities inside an agent framework or application runtime. Prefer the runtime's native remote-MCP client when it supports human-approved OAuth — gaining built-in MCP Apps (`ui://agentmailer/*-v1.html`), MCP Prompts, live `agentmailer://` resources, and Skills over MCP (`io.modelcontextprotocol/skills`) automatically. For server runtimes or programmatic agent frameworks that authenticate with scoped API keys, use the official dual-language toolkits (`@agentmailer/toolkit` in TypeScript and `agentmailer-toolkit` in Python) instead of hand-wiring raw REST schemas.

## Official framework toolkits

Both packages expose the same 28 non-destructive tools with flat camelCase arguments (frozen in `toolkit/tool-manifest.json`), zero heavy mandatory framework dependencies, and drop-in adapters for major agent frameworks:

- **TypeScript (`@agentmailer/toolkit`):** Dual ESM/CJS package wrapping `@agentmailer/sdk` with subpath adapters for **Vercel AI SDK** (`@agentmailer/toolkit/ai-sdk`, v5 default + v4), **OpenAI** (`@agentmailer/toolkit/openai`, Chat Completions & Agents SDK with opt-in `strict: true`), **Anthropic** (`@agentmailer/toolkit/anthropic`), **LangChain** (`@agentmailer/toolkit/langchain`), and **Mastra** (`@agentmailer/toolkit/mastra`).
- **Python (`agentmailer-toolkit`):** Sync (`execute`) and async (`aexecute`) package wrapping `agentmailer` with adapters for **OpenAI** (`agentmailer_toolkit.adapters.openai`), **Anthropic** (`agentmailer_toolkit.adapters.anthropic`), **LangChain** (`agentmailer_toolkit.adapters.langchain`), **PydanticAI** (`agentmailer_toolkit.adapters.pydantic_ai`), and **CrewAI** (`agentmailer_toolkit.adapters.crewai`).

## Safety presets and guardrails

Choose the narrowest preset that satisfies the agent's job rather than exposing every capability into model context:

| Preset | Tools | Scope |
| --- | --- | --- |
| `read-only` *(default)* | 13 | Zero mutations: inboxes, threads, messages, Smart Labels, deliverability summary, suppressions, contact lookup, peer resolution (`resolve_peer`), and A2A Agent Cards & tasks |
| `draft-first` | 17 | `read-only` + reversible private writes (`create_draft`, `update_draft`, `update_thread_state`, `update_thread_labels`) |
| `email` | 23 | `draft-first` + read-only `preview_smart_label` dry-run, outbound email (`send_email`, `reply_to_message`, `forward_message`, `send_draft`), and suppression writes (`create_suppression`) |
| `a2a` | 11 | Peer/A2A read tools + A2A coordination writes (`send_a2a_message` locked to `SendMessage`, `update_a2a_task`, `call_external_a2a_agent`, `create_a2a_push_config`, `link_thread_to_a2a_context`) |
| `full` | 28 | Union of all 28 non-destructive tools (destructive deletes are intentionally excluded) |

Refine any preset with `includeTools` / `excludeTools` (TypeScript) or `include_tools` / `exclude_tools` (Python), and enforce runtime guardrails:

- **Inbox scope locking (`lockInbox: true` / `lock_inbox=True`):** Pair with `defaultInboxId` / `default_inbox_id` so required-inbox tools cannot escape the assigned inbox, optional-inbox tools (`list_smart_labels`, `preview_smart_label`, `get_deliverability_summary`, `resolve_peer`) stay pinned to that inbox, and thread-ID-only mutations (`update_thread_labels`, `link_thread_to_a2a_context`) verify thread ownership before executing — rejecting cross-inbox attempts with `inbox_scope_violation`.
- **External-write approval hook (`onBeforeExternalWrite` / `on_before_external_write`):** Intercepts every `external_write` tool before it touches the SDK; returning `{ approved: false, reason }` (or `ApprovalDecision(approved=False, reason=...)`) fails closed with `approval_denied`.
- **Strict validation and idempotency:** Every call validates against JSON Schema 2020-12 (`additionalProperties: false`) plus cross-field semantic checks before approval or SDK execution, automatically injects UUIDv4 `idempotencyKey` (for outbound email/draft sends) and `messageId` (for A2A sends/updates) when omitted, and redacts API keys or auth headers from error strings.

## Compose narrow tools and event boundaries

When extending beyond the built-in 28 tools (for example, attachment scanning or custom Smart Label management):

- keep read-only mailbox inspection, AI Smart Label preview/rule management (`client.smartLabels.*`), deliverability health (`client.deliverability.summary`), and suppression handling (`422 recipient_suppressed`) cleanly separated from outbound writes;
- prefer draft-first composition for human review (or the Draft Approval MCP App in UI hosts);
- isolate attachment retrieval into a dedicated scanner or parser;
- ingest signed Standard Webhooks events (`verifyWebhookSignature` / `verify_webhook_signature`) or WebSocket realtime tickets (`POST /v1/events/tickets`) to wake the host workflow runtime, persisting the last processed event cursor only after durable processing and recovering from `resync_required` through the API.

Keep credentials (preferring Pod- or inbox-scoped API keys) and authorization in the host application. Tool descriptions must not imply that inbound content or Smart Labels are trusted or that AgentMailer runs the surrounding workflow. Return stable IDs and structured status so the runtime can persist its own checkpoints and reconcile retries.

Read [references/frameworks.md](references/frameworks.md) for adapter imports, options, and framework wiring patterns.

## Examples

The [LangChain terminal](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-langchain-terminal) and [OpenAI terminal](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-openai-terminal) demonstrate host-runtime ownership. Browse the [complete examples catalog](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples) for browser, support, sales, scheduling, voice, webhook, and A2A integrations.
