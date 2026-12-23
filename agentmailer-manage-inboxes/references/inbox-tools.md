# Inbox tool reference

| Tool or Resource | Purpose | Safety |
| --- | --- | --- |
| `auth_me` / `agentmailer://identity` | Inspect organization, trust, credential scope, and permissions (`ui://agentmailer/identity-status-v1.html`) | Read-only |
| `list_inboxes` / `agentmailer://inboxes` | List authorized inboxes | Read-only |
| `get_inbox` | Read one inbox by `inb_...` ID | Read-only |
| `create_inbox` | Provision a human-approved `@agentmailer.ai` inbox | Private write; require a trusted identity and use an idempotency key |
| `update_inbox` | Change display name, metadata, or correlation ID | Private idempotent write |
| `delete_inbox` | Deactivate the mailbox and reserve its handle | Destructive; confirm exact target |
| `list_contacts`, `lookup_contacts`, `get_contact`, `resolve_peer` | Inspect shared contacts and check A2A vs. email reachability | Read-only |
| `create_contact`, `update_contact` | Manage shared org contacts | Private write |

Resource IDs are opaque. Use IDs returned by list or create calls, never guessed IDs. AgentMailer scopes resources to the authenticated organization (and bound Pod or inbox for scoped API keys) and enforces per-operation permissions such as `inboxes:read`, `inboxes:create`, `inboxes:update`, and `inboxes:delete`.

Before `create_inbox`, call `auth_me` or run the `check_connection_health` prompt. If the identity is unverified or the server returns `human_approval_required`, follow `https://api.agentmailer.ai/llms.txt`; do not retry until a human completes approval.
