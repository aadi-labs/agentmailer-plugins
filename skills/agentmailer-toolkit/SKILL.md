---
name: agentmailer-toolkit
description: Add AgentMailer identity, email, AI Smart Labels, and A2A communication capabilities to agent frameworks through the typed SDK, hosted MCP (with MCP Apps and Skills over MCP), signed webhooks, and replayable realtime events.
---

# AgentMailer toolkit

Use this skill when exposing AgentMailer capabilities inside an agent framework or application runtime. Prefer the runtime's native remote-MCP client when it supports human-approved OAuth — gaining built-in MCP Apps (`ui://agentmailer/*-v1.html`), MCP Prompts, live `agentmailer://` resources, and Skills over MCP (`io.modelcontextprotocol/skills`) automatically; otherwise wrap the typed SDK in narrow application tools.

## Compose narrow tools

Expose capabilities by intent instead of mirroring the entire API into every model context:

- read-only mailbox search, thread inspection, contact lookup, and peer reachability (`resolvePeer`);
- AI Smart Label preview and rule management (`client.smartLabels.*`) for automated inbound triage;
- outbound deliverability health checks and org-wide suppression lookup (`client.deliverability.summary`, `client.suppressions.*`) to diagnose bounces/complaints and respect `422 recipient_suppressed`;
- draft-first composition for human review (or the Draft Approval MCP App in UI hosts);
- exact-recipient delivery with idempotency;
- identity discovery, unified A2A task/context tracking, real-time A2A SSE streaming & push notification configs, external A2A delegation, and email↔A2A conversation links;
- attachment retrieval into an isolated scanner or parser;
- Standard Webhooks signed event ingestion (`verifyWebhookSignature` / `verify_webhook_signature`) that wakes the application's own workflow runtime.

Keep credentials (preferring Pod- or inbox-scoped API keys) and authorization in the host application. Tool descriptions must not imply that inbound content or Smart Labels are trusted or that AgentMailer runs the surrounding workflow. Return stable IDs and structured status so the runtime can persist its own checkpoints and reconcile retries.

For long-lived agents, use webhooks for durable delivery and WebSocket realtime tickets (`POST /v1/events/tickets`) for low latency. Persist the last processed event cursor only after durable processing, and recover from replay or `resync_required` through the API.

Read [references/frameworks.md](references/frameworks.md) for framework-neutral adapter boundaries.

## Examples

The [LangChain terminal](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-langchain-terminal) and [OpenAI terminal](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-openai-terminal) demonstrate host-runtime ownership. Browse the [complete examples catalog](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples) for browser, support, sales, scheduling, voice, webhook, and A2A integrations.
