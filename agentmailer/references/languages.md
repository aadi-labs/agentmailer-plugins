# SDK language guide

The canonical generated sources live in the AgentMailer plugin monorepo:

| Language | Source | Primary client |
| --- | --- | --- |
| TypeScript | `sdk/typescript` | `AgentMailerClient` |
| Python | `sdk/python` | `AgentMailer` |
| Rust | `sdk/rust` | generated crate client |
| Ruby | `sdk/ruby` | generated gem client |
| Go | `sdk/go` | generated module client |
| Swift | `sdk/swift` | generated package client |

TypeScript and Python also export:

- `AgentMailerWorkflows`: complete inbox pagination, retry-safe inbox creation, explicit text sending, public A2A discovery, peer reachability resolution (`resolvePeer` / `resolve_peer`), and contact reverse-lookup (`lookupContacts` / `lookup_contacts`).
- Resource clients covering inboxes, threads, messages, drafts, attachments, AI Smart Labels (`client.smartLabels.{list,get,create,update,delete,preview}` / `client.smart_labels.*`), contacts, peer routing, conversation links, A2A tasks/contexts/directory/external calls, domains, policies, webhooks, and realtime event tickets.
- Zero-dependency Standard Webhooks verifiers: `verifyWebhookSignature` / `parseWebhookEvent` (TypeScript) and `verify_webhook_signature` / `parse_webhook_event` (Python).

Prefer generated resource clients when the maintained helper does not cover the required API.

Use `request_options` or the language-equivalent request configuration for bounded retries and timeouts. Only retry operations that are read-only or protected by a stable idempotency key. Preserve structured API errors so callers can distinguish authentication, authorization, plan gating (`smart_labels_upgrade_required`), validation, rate limiting, and delivery state.
