# Deliverability & Suppressions tool and API reference

## MCP tools and permissions

| MCP Tool | Purpose | Permission & Key Scope | REST Endpoint |
| --- | --- | --- | --- |
| `get_deliverability_summary` | Fetch delivery/bounce/complaint rates, health status, failing domains, recent failures, and org suppression count | `metrics:read` (scoped keys constrained to bound Pod/inbox) | `GET /v1/deliverability` |
| `list_suppressions` | List and filter org-wide suppressions (`reason`, `query`, `limit`, `cursor`) | `lists:read` (allowed for org, Pod, and inbox keys) | `GET /v1/suppressions` |
| `create_suppression` | Manually add or update an org-wide email suppression (`email`, optional `note`) | `lists:write` + **unscoped org credential only** | `POST /v1/suppressions` |
| `delete_suppression` | Remove a suppression by ID (`sup_...`) or email address | `lists:write` + **unscoped org credential only** | `DELETE /v1/suppressions/{target}` |

## SDK and CLI equivalents

- **TypeScript / JavaScript:** `client.deliverability.summary({ podId?, inboxId?, range? })`, `client.suppressions.list({ reason?, query?, limit?, cursor? })`, `client.suppressions.create({ email, note? })`, `client.suppressions.delete(target)`.
- **Python:** `client.deliverability.summary(...)`, `client.suppressions.list(...)`, `client.suppressions.create(...)`, `client.suppressions.delete(target)`.
- **CLI:** `agentmailer deliverability summary [--pod-id ...] [--inbox-id ...] [--range 7d|30d|90d]` and `agentmailer suppressions list | create | delete`.

## Health status thresholds

| Metric | Healthy | Warning | Critical |
| --- | --- | --- | --- |
| Hard bounce rate (`hardBounced / outboundSent`) | `< 2%` | `2% – < 5%` | `>= 5%` |
| Complaint rate (`complained / outboundSent`) | `< 0.05%` | `0.05% – < 0.1%` | `>= 0.1%` |

`healthStatus` is `"critical"` if either metric is critical, `"warning"` if either metric is in warning, and `"healthy"` otherwise (including zero-traffic windows).

## Suppression reasons & delivery invariants

- `hard_bounce`: automatically created on permanent bounce delivery events (never on transient soft bounces).
- `complaint`: automatically created on spam complaint delivery events.
- `manual`: added by an operator or authorized agent for explicit opt-outs.
- Delivery status transitions are monotonic (`queued < sent < delivered < rejected < bounced < complained`): an out-of-order delivery notification never downgrades a bounced or complained message.
- `totals.suppressedCount` always reflects active **organization-wide** suppressions even when viewing Pod- or inbox-scoped deliverability metrics.

## Error codes

| Status | Error Code | Meaning and recovery |
| --- | --- | --- |
| `422` | `recipient_suppressed` | One or more `to`/`cc`/`bcc` recipients are suppressed; report the blocked addresses and obtain explicit human confirmation before unsuppressing |
| `403` | `api_key_scope_forbidden` | A Pod- or inbox-scoped key attempted to mutate org-wide suppressions or query deliverability outside its bound scope |
| `403` | `insufficient_permission` | Missing `lists:read`, `lists:write`, or `metrics:read` |
| `404` | `suppression_not_found` | Target suppression ID (`sup_...`) or email address does not exist in this organization |
| `400` | `invalid_cursor` / `invalid_request` | Malformed pagination cursor, invalid range, or invalid target identifier |
