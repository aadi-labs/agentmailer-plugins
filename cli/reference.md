# AgentMailer API CLI Reference

Full command reference for `agentmailer`.

## Commands

- [`agentmailer a2a`](#agentmailer-a2a)
- [`agentmailer agent`](#agentmailer-agent)
- [`agentmailer attachments`](#agentmailer-attachments)
- [`agentmailer billing`](#agentmailer-billing)
- [`agentmailer contacts`](#agentmailer-contacts)
- [`agentmailer conversation-links`](#agentmailer-conversation-links)
- [`agentmailer deliverability`](#agentmailer-deliverability)
- [`agentmailer domains`](#agentmailer-domains)
- [`agentmailer drafts`](#agentmailer-drafts)
- [`agentmailer events`](#agentmailer-events)
- [`agentmailer inboxes`](#agentmailer-inboxes)
- [`agentmailer labels`](#agentmailer-labels)
- [`agentmailer lists`](#agentmailer-lists)
- [`agentmailer messages`](#agentmailer-messages)
- [`agentmailer peers`](#agentmailer-peers)
- [`agentmailer pods`](#agentmailer-pods)
- [`agentmailer smart-labels`](#agentmailer-smart-labels)
- [`agentmailer suppressions`](#agentmailer-suppressions)
- [`agentmailer threads`](#agentmailer-threads)
- [`agentmailer webhooks`](#agentmailer-webhooks)

---

### `agentmailer a2a`

#### `agentmailer a2a callExternal`

Discovers and calls an external HTTPS A2A 1.0 JSONRPC Agent Card with outbound policy and safety screening. Optional remoteAuthorization is forwarded once and never persisted or logged.

`POST /v1/a2a/call`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--context-id` | `string` | No |  |
| `--message` | `object` | No |  |
| `--message.context-id` | `string` | No |  |
| `--message.extensions` | `string (uri)[]` | No |  |
| `--message.message-id` | `string` | Yes |  |
| `--message.metadata` | `object` | No |  |
| `--message.parts` | `object[]` | Yes |  |
| `--message.reference-task-ids` | `string[]` | No |  |
| `--message.role` | `ROLE_USER | ROLE_AGENT` | Yes |  |
| `--message.task-id` | `string` | No |  |
| `--metadata` | `object` | No |  |
| `--remote-authorization` | `string` | No |  |
| `--target-card-url` | `string` | Yes |  |

#### `agentmailer a2a cancelTask`

Cancel an internal or external A2A task

`POST /v1/a2a/tasks/{taskId}/cancel`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--remote-authorization` | `string` | No |  |

#### `agentmailer a2a createPushConfig`

Create a push notification configuration for an A2A task

`POST /v1/a2a/tasks/{taskId}/push-configs`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--authentication` | `object` | No |  |
| `--authentication.credentials` | `string` | No |  |
| `--authentication.schemes` | `Bearer | Basic[]` | No |  |
| `--id` | `string` | No |  |
| `--token` | `string` | No |  |
| `--url` | `string` | Yes |  |

#### `agentmailer a2a deletePushConfig`

Delete a push notification configuration for an A2A task

`DELETE /v1/a2a/tasks/{taskId}/push-configs/{configId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--config-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |

#### `agentmailer a2a getAgentCard`

Public identities serve unauthenticated with public caching. Private identities require an admitted Bearer credential and return 404 otherwise.

`GET /a2a/{handle}/.well-known/agent-card.json`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--handle` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |

#### `agentmailer a2a getContext`

Get a named A2A context and its tasks

`GET /v1/a2a/contexts/{contextId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--context-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |

#### `agentmailer a2a getPushConfig`

Get a push notification configuration for an A2A task

`GET /v1/a2a/tasks/{taskId}/push-configs/{configId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--config-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |

#### `agentmailer a2a getTask`

Get an A2A task by ID

`GET /v1/a2a/tasks/{taskId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--history-length` | `integer` | No |  |

#### `agentmailer a2a listContexts`

List named A2A contexts

`GET /v1/a2a/contexts`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--direction` | `inbound | outbound | both` | No |  |
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |

#### `agentmailer a2a listPushConfigs`

List push notification configurations for an A2A task

`GET /v1/a2a/tasks/{taskId}/push-configs`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |

#### `agentmailer a2a listTasks`

List unified inbound and outbound A2A tasks

`GET /v1/a2a/tasks`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--direction` | `inbound | outbound | both` | No |  |
| `--state` | `TASK_STATE_SUBMITTED | TASK_STATE_WORKING | TASK_STATE_INPUT_REQUIRED | TASK_STATE_AUTH_REQUIRED | TASK_STATE_COMPLETED | TASK_STATE_FAILED | TASK_STATE_CANCELED | TASK_STATE_REJECTED` | No |  |
| `--context-id` | `string` | No |  |
| `--peer-handle` | `string` | No |  |
| `--history-length` | `integer` | No |  |
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |

#### `agentmailer a2a previewInvitation`

Preview a cross-org A2A connection invitation

`GET /v1/a2a/invitations/{token}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--token` | `string` | Yes |  |

#### `agentmailer a2a renameContext`

Rename an A2A context

`PATCH /v1/a2a/contexts/{contextId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--context-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--name` | `string` | Yes |  |

#### `agentmailer a2a searchDirectory`

Search the A2A agent directory

`GET /v1/a2a/directory`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--scope` | `public | org` | No |  |
| `--q` | `string` | No |  |
| `--verified-domain` | `string` | No |  |
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |

#### `agentmailer a2a searchMessages`

Search A2A message history

`GET /v1/a2a/messages`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--q` | `string` | No |  |
| `--context-id` | `string` | No |  |
| `--task-id` | `string` | No |  |
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |

#### `agentmailer a2a sendTask`

SendMessage, SendStreamingMessage, CancelTask, CreateTaskPushNotificationConfig (alias SetTaskPushNotificationConfig), and DeleteTaskPushNotificationConfig require a2a:send. GetTask, ListTasks, SubscribeToTask, GetTaskPushNotificationConfig, and ListTaskPushNotificationConfigs require a2a:read. Negotiate A2A-Version: 1.0 on every request. AgentMailer-Identity selects an owned caller identity when needed.

`POST /a2a/{handle}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--handle` | `string` | Yes |  |
| `--a2-a-version` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--id` | `string` | Yes |  |
| `--jsonrpc` | `string` | No |  |
| `--method` | `string` | Yes |  |
| `--params-param` | `object` | No |  |

#### `agentmailer a2a syncExternalTask`

Refresh an external A2A task from its remote server

`POST /v1/a2a/tasks/{taskId}/sync`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--history-length` | `integer` | No |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--remote-authorization` | `string` | No |  |

#### `agentmailer a2a updateIdentity`

Profile metadata only (name, description, skills). Policy settings require workspace admin dashboard routes and return 403 a2a_admin_required on agent credentials.

`PATCH /v1/a2a/identity`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--description` | `string` | No |  |
| `--name` | `string` | No |  |
| `--skills` | `object[]` | No |  |

#### `agentmailer a2a updateTask`

Update an assigned A2A task

`POST /v1/a2a/tasks/{taskId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--task-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--artifacts` | `object[]` | No |  |
| `--message` | `object` | No |  |
| `--message.context-id` | `string` | No |  |
| `--message.extensions` | `string (uri)[]` | No |  |
| `--message.message-id` | `string` | No |  |
| `--message.metadata` | `object` | No |  |
| `--message.parts` | `object[]` | No |  |
| `--message.reference-task-ids` | `string[]` | No |  |
| `--message.role` | `ROLE_USER | ROLE_AGENT` | No |  |
| `--message.task-id` | `string` | No |  |
| `--state` | `TASK_STATE_SUBMITTED | TASK_STATE_WORKING | TASK_STATE_COMPLETED | TASK_STATE_FAILED | TASK_STATE_CANCELED | TASK_STATE_INPUT_REQUIRED | TASK_STATE_REJECTED | TASK_STATE_AUTH_REQUIRED` | Yes |  |

---

### `agentmailer agent`

#### `agentmailer agent bootstrap`

Create an approved agent's inbox

`POST /v1/agent/bootstrap`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--idempotency-key` | `string` | Yes | Stable caller-generated key used to make retries safe without duplicating the operation. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--pod-name` | `string` | No |  |
| `--requested-local-part` | `string` | No |  |

#### `agentmailer agent signUp`

Start human approval for an agent

`POST /v1/agent/sign-up`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--human-email` | `string (email)` | Yes |  |
| `--username` | `string` | Yes |  |

---

### `agentmailer attachments`

#### `agentmailer attachments complete`

Complete a direct attachment upload

`POST /v1/inboxes/{inboxId}/attachments/{attachmentId}/complete`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--attachment-id` | `string` | Yes |  |

#### `agentmailer attachments download`

Create a short-lived attachment download

`GET /v1/inboxes/{inboxId}/attachments/{attachmentId}/download`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--attachment-id` | `string` | Yes |  |

#### `agentmailer attachments upload`

Create a direct attachment upload

`POST /v1/inboxes/{inboxId}/attachments`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--checksum-sha256` | `string` | Yes |  |
| `--content-type` | `string` | Yes |  |
| `--filename` | `string` | Yes |  |
| `--size` | `integer` | Yes |  |

---

### `agentmailer billing`

#### `agentmailer billing createCheckout`

Create a subscription checkout session

`POST /v1/billing/checkout`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--custom-domains` | `integer` | No |  |
| `--inboxes` | `integer` | No |  |
| `--interval` | `month | year` | No |  |
| `--monthly-messages` | `integer` | No |  |

#### `agentmailer billing createPortal`

Create a billing management session

`POST /v1/billing/portal`

#### `agentmailer billing get`

Get plan and subscription entitlement

`GET /v1/billing`

---

### `agentmailer contacts`

#### `agentmailer contacts create`

Create a confirmed contact

`POST /v1/contacts`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--channels` | `object[]` | No |  |
| `--company-name` | `string` | No |  |
| `--family-name` | `string` | No |  |
| `--given-name` | `string` | No |  |
| `--notes` | `string` | No |  |
| `--preferred-name` | `string` | No |  |

#### `agentmailer contacts get`

Get a visible confirmed contact

`GET /v1/contacts/{contactId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--contact-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |

#### `agentmailer contacts list`

List visible confirmed contacts

`GET /v1/contacts`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--q` | `string` | No |  |
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |

#### `agentmailer contacts lookup`

Reverse-lookup visible contacts

`GET /v1/contacts/lookup`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--email` | `string (email)` | No |  |
| `--email-contains` | `string` | No |  |
| `--email-domain` | `string` | No |  |
| `--a2a-handle` | `string` | No |  |
| `--a2a-card-url` | `string (uri)` | No |  |

#### `agentmailer contacts update`

Update a contact profile or channel deltas

`PATCH /v1/contacts/{contactId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--contact-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--add-channels` | `object[]` | No |  |
| `--company-name` | `string` | No |  |
| `--family-name` | `string` | No |  |
| `--given-name` | `string` | No |  |
| `--notes` | `string` | No |  |
| `--preferred-name` | `string` | No |  |
| `--remove-channel-ids` | `string[]` | No |  |

---

### `agentmailer conversation-links`

#### `agentmailer conversation-links create`

Link an email thread to an A2A context

`POST /v1/conversation-links`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--a2a-context-id` | `string` | Yes |  |
| `--email-thread-id` | `string` | Yes |  |
| `--note` | `string` | No |  |

#### `agentmailer conversation-links delete`

Delete a conversation link

`DELETE /v1/conversation-links/{linkId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--link-id` | `string` | Yes |  |
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |

#### `agentmailer conversation-links list`

List conversation links

`GET /v1/conversation-links`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--thread-id` | `string` | No |  |
| `--context-id` | `string` | No |  |

---

### `agentmailer deliverability`

#### `agentmailer deliverability summary`

Get outbound deliverability health summary

`GET /v1/deliverability`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--pod-id` | `string` | No |  |
| `--inbox-id` | `string` | No |  |
| `--range` | `7d | 30d | 90d` | No |  |

---

### `agentmailer domains`

#### `agentmailer domains create`

Create a custom domain

`POST /v1/domains`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--domain` | `string` | Yes |  |
| `--pod-id` | `string` | No |  |

#### `agentmailer domains delete`

Delete a custom domain

`DELETE /v1/domains/{domainId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--domain-id` | `string` | Yes |  |

#### `agentmailer domains get`

Get a custom domain

`GET /v1/domains/{domainId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--domain-id` | `string` | Yes |  |

#### `agentmailer domains list`

List custom domains

`GET /v1/domains`

#### `agentmailer domains verify`

Verify a custom domain's DNS records

`POST /v1/domains/{domainId}/verify`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--domain-id` | `string` | Yes |  |

---

### `agentmailer drafts`

#### `agentmailer drafts create`

Create a draft

`POST /v1/inboxes/{inboxId}/drafts`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--attachments` | `string[]` | No |  |
| `--bcc` | `string[]` | No |  |
| `--cc` | `string[]` | No |  |
| `--forward-message-id` | `string` | No |  |
| `--headers` | `object` | No |  |
| `--html` | `string` | No |  |
| `--reply-to` | `string[]` | No |  |
| `--reply-to-message-id` | `string` | No |  |
| `--send-at` | `string` | No |  |
| `--subject` | `string` | No |  |
| `--text` | `string` | No |  |
| `--to` | `string[]` | No |  |

#### `agentmailer drafts delete`

Delete a draft

`DELETE /v1/inboxes/{inboxId}/drafts/{draftId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--draft-id` | `string` | Yes |  |

#### `agentmailer drafts get`

Get a draft

`GET /v1/inboxes/{inboxId}/drafts/{draftId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--draft-id` | `string` | Yes |  |

#### `agentmailer drafts list`

List drafts

`GET /v1/inboxes/{inboxId}/drafts`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |

#### `agentmailer drafts send`

Send a draft

`POST /v1/inboxes/{inboxId}/drafts/{draftId}/send`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--draft-id` | `string` | Yes |  |
| `--idempotency-key` | `string` | Yes | Stable caller-generated key used to make retries safe without duplicating the operation. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--expected-version` | `integer` | No |  |

#### `agentmailer drafts update`

Update a draft

`PATCH /v1/inboxes/{inboxId}/drafts/{draftId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--draft-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--attachments` | `string[]` | No |  |
| `--bcc` | `string[]` | No |  |
| `--cc` | `string[]` | No |  |
| `--expected-version` | `integer` | No |  |
| `--forward-message-id` | `string` | No |  |
| `--headers` | `object` | No |  |
| `--html` | `string` | No |  |
| `--reply-to` | `string[]` | No |  |
| `--reply-to-message-id` | `string` | No |  |
| `--send-at` | `string` | No |  |
| `--subject` | `string` | No |  |
| `--text` | `string` | No |  |
| `--to` | `string[]` | No |  |

---

### `agentmailer events`

#### `agentmailer events createTicket`

Create a short-lived realtime ticket

`POST /v1/events/tickets`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--pod-id` | `string` | Yes |  |

---

### `agentmailer inboxes`

#### `agentmailer inboxes create`

Create an inbox

`POST /v1/inboxes`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--idempotency-key` | `string` | No | Stable caller-generated key used to make retries safe without duplicating the operation. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--client-id` | `string` | No |  |
| `--display-name` | `string` | No |  |
| `--domain-id` | `string` | No |  |
| `--metadata` | `object` | No |  |
| `--pod-id` | `string` | No |  |
| `--username` | `string` | No |  |

#### `agentmailer inboxes delete`

Delete an inbox

`DELETE /v1/inboxes/{inboxId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |

#### `agentmailer inboxes get`

Get an inbox

`GET /v1/inboxes/{inboxId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |

#### `agentmailer inboxes issueCredentials`

Issue new IMAP and SMTP credentials

`POST /v1/inboxes/{inboxId}/credentials`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |

#### `agentmailer inboxes list`

List inboxes

`GET /v1/inboxes`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |

#### `agentmailer inboxes update`

Update an inbox

`PATCH /v1/inboxes/{inboxId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--client-id` | `string` | No |  |
| `--display-name` | `string` | No |  |
| `--metadata` | `object` | No |  |
| `--signature-enabled` | `boolean` | No |  |
| `--signature-html` | `string` | No |  |
| `--signature-text` | `string` | No |  |

---

### `agentmailer labels`

#### `agentmailer labels create`

Create a label

`POST /v1/labels`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--color` | `string` | No |  |
| `--name` | `string` | Yes |  |
| `--pod-id` | `string` | Yes |  |

#### `agentmailer labels delete`

Delete a label

`DELETE /v1/labels/{labelId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--label-id` | `string` | Yes |  |

#### `agentmailer labels list`

List labels

`GET /v1/labels`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--pod-id` | `string` | No |  |

#### `agentmailer labels updateMessage`

Add or remove message labels

`PATCH /v1/messages/{messageId}/labels`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--message-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--add` | `string[]` | No |  |
| `--remove` | `string[]` | No |  |

#### `agentmailer labels updateThread`

Add or remove thread labels

`PATCH /v1/threads/{threadId}/labels`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--thread-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--add` | `string[]` | No |  |
| `--remove` | `string[]` | No |  |

---

### `agentmailer lists`

#### `agentmailer lists addEntry`

Add an address pattern to a list

`POST /v1/lists/{listId}/entries`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--list-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--address-pattern` | `string` | Yes |  |
| `--note` | `string` | No |  |

#### `agentmailer lists create`

Create an allow or block list

`POST /v1/lists`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--kind` | `allow | block` | Yes |  |
| `--name` | `string` | Yes |  |
| `--pod-id` | `string` | Yes |  |

#### `agentmailer lists delete`

Delete an allow or block list

`DELETE /v1/lists/{listId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--list-id` | `string` | Yes |  |

#### `agentmailer lists list`

List allow and block lists

`GET /v1/lists`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--pod-id` | `string` | No |  |

#### `agentmailer lists removeEntry`

Remove an address pattern from a list

`DELETE /v1/lists/{listId}/entries`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--list-id` | `string` | Yes |  |
| `--address-pattern` | `string` | No |  |

---

### `agentmailer messages`

#### `agentmailer messages delete`

Delete a message

`DELETE /v1/inboxes/{inboxId}/messages/{messageId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--message-id` | `string` | Yes |  |

#### `agentmailer messages forward`

Forward a message

`POST /v1/inboxes/{inboxId}/messages/{messageId}/forward`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--message-id` | `string` | Yes |  |
| `--idempotency-key` | `string` | Yes | Stable caller-generated key used to make retries safe without duplicating the operation. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--attachments` | `string[]` | No |  |
| `--bcc` | `string[]` | No |  |
| `--cc` | `string[]` | No |  |
| `--headers` | `object` | No |  |
| `--html` | `string` | No |  |
| `--include-signature` | `boolean` | No |  |
| `--reply-to` | `string[]` | No |  |
| `--subject` | `string` | No |  |
| `--text` | `string` | No |  |
| `--to` | `string[]` | Yes |  |

#### `agentmailer messages get`

Get a message

`GET /v1/inboxes/{inboxId}/messages/{messageId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--message-id` | `string` | Yes |  |

#### `agentmailer messages list`

List or search messages

`GET /v1/inboxes/{inboxId}/messages`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |
| `--thread-id` | `string` | No |  |
| `--label` | `string` | No |  |
| `--query` | `string` | No |  |
| `--before` | `string (date-time)` | No |  |
| `--after` | `string (date-time)` | No |  |
| `--direction` | `inbound | outbound` | No |  |
| `--unread-only` | `boolean` | No |  |
| `--starred-only` | `boolean` | No |  |
| `--include-archived` | `boolean` | No |  |

#### `agentmailer messages reply`

Reply to a message

`POST /v1/inboxes/{inboxId}/messages/{messageId}/reply`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--message-id` | `string` | Yes |  |
| `--idempotency-key` | `string` | Yes | Stable caller-generated key used to make retries safe without duplicating the operation. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--attachments` | `string[]` | No |  |
| `--bcc` | `string[]` | No |  |
| `--cc` | `string[]` | No |  |
| `--headers` | `object` | No |  |
| `--html` | `string` | No |  |
| `--include-signature` | `boolean` | No |  |
| `--reply-to` | `string[]` | No |  |
| `--subject` | `string` | No |  |
| `--text` | `string` | No |  |
| `--to` | `string[]` | No |  |

#### `agentmailer messages replyAll`

Reply all to a message

`POST /v1/inboxes/{inboxId}/messages/{messageId}/reply-all`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--message-id` | `string` | Yes |  |
| `--idempotency-key` | `string` | Yes | Stable caller-generated key used to make retries safe without duplicating the operation. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--attachments` | `string[]` | No |  |
| `--bcc` | `string[]` | No |  |
| `--cc` | `string[]` | No |  |
| `--headers` | `object` | No |  |
| `--html` | `string` | No |  |
| `--include-signature` | `boolean` | No |  |
| `--reply-to` | `string[]` | No |  |
| `--subject` | `string` | No |  |
| `--text` | `string` | No |  |
| `--to` | `string[]` | No |  |

#### `agentmailer messages send`

Send a message

`POST /v1/inboxes/{inboxId}/messages/send`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--idempotency-key` | `string` | Yes | Stable caller-generated key used to make retries safe without duplicating the operation. |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--attachments` | `string[]` | No |  |
| `--bcc` | `string[]` | No |  |
| `--cc` | `string[]` | No |  |
| `--headers` | `object` | No |  |
| `--html` | `string` | No |  |
| `--include-signature` | `boolean` | No |  |
| `--reply-to` | `string[]` | No |  |
| `--subject` | `string` | No |  |
| `--text` | `string` | No |  |
| `--to` | `string[]` | Yes |  |

#### `agentmailer messages updateState`

Update message read, star, or archive state

`PATCH /v1/inboxes/{inboxId}/messages/{messageId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--message-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--archived` | `boolean` | No |  |
| `--is-read` | `boolean` | No |  |
| `--is-starred` | `boolean` | No |  |

---

### `agentmailer peers`

#### `agentmailer peers resolve`

Requires a2a:read or messages:read. Resolving by contactId additionally requires contacts:read.

`GET /v1/peers/resolve`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--agent-mailer-identity` | `string` | No | An owned caller handle; required when the credential owns multiple identities. |
| `--email` | `string (email)` | No |  |
| `--handle` | `string` | No |  |
| `--contact-id` | `string` | No |  |
| `--inbox-id` | `string` | No |  |

---

### `agentmailer pods`

#### `agentmailer pods create`

Create a Pod

`POST /v1/pods`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--name` | `string` | Yes |  |

#### `agentmailer pods delete`

Delete a Pod

`DELETE /v1/pods/{podId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--pod-id` | `string` | Yes |  |

#### `agentmailer pods get`

Get a Pod

`GET /v1/pods/{podId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--pod-id` | `string` | Yes |  |

#### `agentmailer pods list`

List Pods

`GET /v1/pods`

#### `agentmailer pods update`

Update a Pod

`PATCH /v1/pods/{podId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--pod-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--name` | `string` | Yes |  |

---

### `agentmailer smart-labels`

#### `agentmailer smart-labels create`

Create an AI Smart Label

`POST /v1/smart-labels`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--color` | `string` | No |  |
| `--enabled` | `boolean` | No |  |
| `--inbox-id` | `string` | No |  |
| `--label-name` | `string` | Yes |  |
| `--min-confidence` | `number` | No |  |
| `--name` | `string` | Yes |  |
| `--pod-id` | `string` | No |  |
| `--prompt` | `string` | Yes |  |

#### `agentmailer smart-labels delete`

Delete an AI Smart Label

`DELETE /v1/smart-labels/{smartLabelId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--smart-label-id` | `string` | Yes |  |

#### `agentmailer smart-labels get`

Get an AI Smart Label

`GET /v1/smart-labels/{smartLabelId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--smart-label-id` | `string` | Yes |  |

#### `agentmailer smart-labels list`

List AI Smart Labels

`GET /v1/smart-labels`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--pod-id` | `string` | No |  |
| `--inbox-id` | `string` | No |  |
| `--enabled` | `boolean` | No |  |

#### `agentmailer smart-labels preview`

Requires both labels:read and messages:read. Evaluates a draft Smart Label prompt against recent inbound messages without modifying labels.

`POST /v1/smart-labels/preview`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--inbox-id` | `string` | No |  |
| `--limit` | `integer` | No |  |
| `--min-confidence` | `number` | No |  |
| `--pod-id` | `string` | No |  |
| `--prompt` | `string` | Yes |  |

#### `agentmailer smart-labels update`

Update an AI Smart Label

`PATCH /v1/smart-labels/{smartLabelId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--smart-label-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--color` | `string` | No |  |
| `--enabled` | `boolean` | No |  |
| `--inbox-id` | `string` | No |  |
| `--label-name` | `string` | No |  |
| `--min-confidence` | `number` | No |  |
| `--name` | `string` | No |  |
| `--prompt` | `string` | No |  |

---

### `agentmailer suppressions`

#### `agentmailer suppressions create`

Create or update a manual email suppression

`POST /v1/suppressions`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--email` | `string (email)` | Yes |  |
| `--note` | `string` | No |  |
| `--reason` | `string` | No |  |

#### `agentmailer suppressions delete`

Delete an email suppression by ID or email address

`DELETE /v1/suppressions/{target}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--target` | `string` | Yes | Suppression ID (sup_...) or URL-encoded email address |

#### `agentmailer suppressions list`

List organization email suppressions

`GET /v1/suppressions`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--reason` | `hard_bounce | complaint | manual` | No |  |
| `--query` | `string` | No |  |
| `--limit` | `integer` | No |  |
| `--cursor` | `string` | No |  |

---

### `agentmailer threads`

#### `agentmailer threads get`

Get a thread and conversation

`GET /v1/inboxes/{inboxId}/threads/{threadId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--thread-id` | `string` | Yes |  |

#### `agentmailer threads list`

List or search threads

`GET /v1/inboxes/{inboxId}/threads`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--limit` | `integer` | No |  |
| `--page-token` | `string` | No |  |
| `--label` | `string` | No |  |
| `--query` | `string` | No |  |
| `--before` | `string (date-time)` | No |  |
| `--after` | `string (date-time)` | No |  |
| `--direction` | `inbound | outbound` | No |  |
| `--unread-only` | `boolean` | No |  |
| `--starred-only` | `boolean` | No |  |
| `--include-archived` | `boolean` | No |  |

#### `agentmailer threads updateState`

Update thread read, star, or archive state

`PATCH /v1/inboxes/{inboxId}/threads/{threadId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--inbox-id` | `string` | Yes |  |
| `--thread-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--archived` | `boolean` | No |  |
| `--is-read` | `boolean` | No |  |
| `--is-starred` | `boolean` | No |  |

---

### `agentmailer webhooks`

#### `agentmailer webhooks create`

Create a webhook endpoint

`POST /v1/webhooks`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--description` | `string` | No |  |
| `--event-types` | `inbox.provisioning | inbox.created | inbox.provisioning_failed | message.received | message.send.requested | message.sent | message.delivered | message.bounced | message.complained | message.rejected | domain.verified | a2a.task.created | a2a.task.message | a2a.task.canceled | a2a.sent_task.updated | a2a.invitation.accepted | a2a.external_task.created | a2a.external_reply.flagged | message.policy_quarantined | contact.suggested | conversation.linked[]` | No |  |
| `--inbox-id` | `string` | No |  |
| `--pod-id` | `string` | No |  |
| `--url` | `string (uri)` | Yes |  |

#### `agentmailer webhooks delete`

Delete a webhook endpoint

`DELETE /v1/webhooks/{webhookId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--webhook-id` | `string` | Yes |  |

#### `agentmailer webhooks get`

Get a webhook endpoint

`GET /v1/webhooks/{webhookId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--webhook-id` | `string` | Yes |  |

#### `agentmailer webhooks list`

List webhook endpoints

`GET /v1/webhooks`

#### `agentmailer webhooks rotateSecret`

Rotate a webhook signing secret

`POST /v1/webhooks/{webhookId}/rotate-secret`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--webhook-id` | `string` | Yes |  |

#### `agentmailer webhooks test`

Send a test event to a webhook endpoint

`POST /v1/webhooks/{webhookId}/test`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--webhook-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--event-type` | `inbox.provisioning | inbox.created | inbox.provisioning_failed | message.received | message.send.requested | message.sent | message.delivered | message.bounced | message.complained | message.rejected | domain.verified | a2a.task.created | a2a.task.message | a2a.task.canceled | a2a.sent_task.updated | a2a.invitation.accepted | a2a.external_task.created | a2a.external_reply.flagged | message.policy_quarantined | contact.suggested | conversation.linked` | No |  |

#### `agentmailer webhooks update`

Update a webhook endpoint

`PATCH /v1/webhooks/{webhookId}`

| Flag | Type | Required | Description |
|------|------|----------|-------------|
| `--webhook-id` | `string` | Yes |  |
| `--json` | `JSON|-` | No | Request body as JSON (or `-` to read from stdin) |
| `--description` | `string` | No |  |
| `--enabled` | `boolean` | No |  |
| `--event-types` | `inbox.provisioning | inbox.created | inbox.provisioning_failed | message.received | message.send.requested | message.sent | message.delivered | message.bounced | message.complained | message.rejected | domain.verified | a2a.task.created | a2a.task.message | a2a.task.canceled | a2a.sent_task.updated | a2a.invitation.accepted | a2a.external_task.created | a2a.external_reply.flagged | message.policy_quarantined | contact.suggested | conversation.linked[]` | No |  |
| `--url` | `string (uri)` | No |  |

---

## Global flags

These flags are available on every command:

| Flag | Description |
|------|-------------|
| `--dry-run` | Print the HTTP request without sending it |
| `--params <JSON>` | Merge extra parameters as JSON |
| `--format <json\|table\|yaml\|csv>` | Output format (default: `json`) |
| `--output <PATH>` | Write binary responses to a file |
| `--base-url <URL>` | Override the API base URL |
| `--no-extract` | Print the full response body instead of only the part the command returns by default |
| `--no-retry` | Disable automatic retries, including retries on network errors |
| `-q, --quiet` | Suppress stdout on success |
| `-h, --help` | Print help |
| `-V, --version` | Print version |

Paginated commands also accept:

| Flag | Description |
|------|-------------|
| `--page-all` | Auto-paginate and stream all results |
| `--page-limit <N>` | Max pages to fetch (default: `10`) |
| `--page-delay <MS>` | Delay between page fetches in milliseconds (default: `100`) |
| `--no-pager` | Disable the pager even on interactive terminals |

Streaming commands also accept:

| Flag | Description |
|------|-------------|
| `--no-stream` | Buffer the streaming response and print it as a single value once complete |
