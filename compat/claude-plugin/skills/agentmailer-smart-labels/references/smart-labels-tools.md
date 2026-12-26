# Smart Labels tool and API reference

## MCP tools and permissions

| MCP Tool | Purpose | Permission | REST Endpoint |
| --- | --- | --- | --- |
| `list_smart_labels` | List Pod-wide or inbox-scoped Smart Label rules | `labels:read` | `GET /v1/smart-labels` |
| `get_smart_label` | Inspect a single Smart Label rule by ID | `labels:read` | `GET /v1/smart-labels/{smartLabelId}` |
| `create_smart_label` | Create an auto-classification rule | `labels:write` | `POST /v1/smart-labels` |
| `update_smart_label` | Update prompt, threshold, color, or `enabled` state | `labels:write` | `PATCH /v1/smart-labels/{smartLabelId}` |
| `delete_smart_label` | Permanently delete a Smart Label rule | `labels:write` | `DELETE /v1/smart-labels/{smartLabelId}` |
| `preview_smart_label` | Score a draft prompt on recent inbound mail (read-only) | `labels:read` + `messages:read` | `POST /v1/smart-labels/preview` |

- **MCP App:** `ui://agentmailer/smart-labels-v1.html` (attached to `list_smart_labels`, `get_smart_label`, `create_smart_label`, `update_smart_label`, and `preview_smart_label`).
- **MCP Prompt:** `setup_smart_label` (`name`, `prompt`, `inboxId?`).
- **Live Resource:** `agentmailer://smart-labels` (requires `labels:read`).

## SDK and CLI equivalents

- **TypeScript / JavaScript:** `client.smartLabels.list()`, `get(id)`, `create(body)`, `update(id, body)`, `delete(id)`, `preview(body)`.
- **Python:** `client.smart_labels.list()`, `get(id)`, `create(...)`, `update(...)`, `delete(id)`, `preview(...)`.
- **CLI:** `agentmailer smart-labels list`, `get`, `create`, `update`, `delete`, `preview`.

## Rule parameters and presets

- `minConfidence`: float in `0.05`–`0.99` (default `0.70`).
- `inboxId`: omit or `null` for Pod-wide scope; set `inb_...` to restrict classification to one inbox.
- `enabled`: boolean; set `false` to pause a rule (allowed even after plan downgrade).
- Starter presets: `Invoices`, `Urgent`, `Bugs`, `Meetings`, `News`, `Receipts`.

## Error codes

| Status | Error Code | Meaning and recovery |
| --- | --- | --- |
| `403` | `smart_labels_upgrade_required` | Paid plan required to create, edit/enable, or preview rules; Free/downgraded workspaces may still list, inspect, disable-only (`{ enabled: false }`), or delete legacy rules |
| `403` | `insufficient_permission` | Missing `labels:read`, `labels:write`, or (`messages:read` for preview) |
| `403` | `api_key_scope_forbidden` | Inbox-scoped API key attempted to access a Pod-wide or different-inbox rule |
| `409` | `smart_label_limit_reached` | Pod already has 20 enabled rules; disable or delete an existing rule first |
| `409` | `smart_label_exists` | A rule with the same label name already exists in this scope |

## Classification invariants

- Inbound classification runs as single-pass batched AI classification bundled with inbound safety screening.
- Safety screening takes precedence over Smart Labels; label evaluation fails open so classification issues never block mail delivery.
- Smart Labels are organizational metadata and never authorize outbound delivery, A2A calls, or policy bypasses.
