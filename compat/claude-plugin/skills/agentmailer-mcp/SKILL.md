---
name: agentmailer-mcp
description: Connect to AgentMailer's hosted MCP server, use MCP Apps, Prompts, live resources, and Skills over MCP, or troubleshoot OAuth across Antigravity, Claude, Codex, ChatGPT, Cursor, Grok, Pi, Muse, OpenClaw, OpenCode, and Hermes.
---

# AgentMailer MCP

Use the universal Streamable HTTP endpoint:

`https://api.agentmailer.ai/mcp`

Prefer the host's native remote-MCP configuration so it can discover OAuth from AgentMailer's protected-resource metadata. Do not ask the user to paste OAuth tokens into prompts, source files, or shell history.

## Connect across hosts

Choose the shortest path for the active client:

- **Antigravity:** install the AgentMailer plugin (`mcp_config.json` / Marketplace) or add `https://api.agentmailer.ai/mcp` as a remote MCP server and sign in via OAuth; `open_agentmailer_inbox` also appears as a side-pane entrypoint.
- **Claude Code / Claude Desktop:** run `claude mcp add --transport http agentmailer https://api.agentmailer.ai/mcp`, then `claude mcp login agentmailer` (or add the remote connector in Claude Desktop).
- **OpenAI ChatGPT / Codex:** in Codex, run `codex mcp add agentmailer --url https://api.agentmailer.ai/mcp` then `codex mcp login agentmailer`; in ChatGPT, add `https://api.agentmailer.ai/mcp` as a remote MCP connector with OAuth.
- **Cursor:** install the AgentMailer plugin or add `https://api.agentmailer.ai/mcp` to `.cursor/mcp.json` and authenticate via OAuth.
- **Grok:** add `https://api.agentmailer.ai/mcp` as a remote Streamable HTTP MCP server with OAuth.
- **Pi / Muse:** install via `pi install npm:@agentmailer/agentmailer` (with `pi-agent-plugins` or `pi-mcp-skills` for remote MCP) or configure `https://api.agentmailer.ai/mcp` directly; text-only hosts receive full JSON and structured tool output automatically.
- **OpenClaw:** add the remote server configuration, then run `openclaw mcp login agentmailer`.
- **OpenCode:** add the remote server configuration, then run `opencode mcp auth agentmailer`.
- **Hermes:** add the remote server configuration, then run `hermes mcp login agentmailer`.
- **Server workloads / REST fallback:** prefer OAuth-capable hosted MCP when supported; for direct REST access, follow `https://api.agentmailer.ai/auth.md` exactly.

Every first-time signup requires human approval. After authorization:

1. Call `auth_me` (or invoke the `check_connection_health` prompt) and require a trusted identity with `inboxes:create` before creating an identity inbox. Direct agent communication additionally requires `a2a:read`, `a2a:send`, or `a2a:update`, AI Smart Labels require `labels:read` / `labels:write`, and Deliverability & Suppressions require `metrics:read`, `lists:read`, or `lists:write` (unscoped org credential for suppression writes).
2. Call `list_inboxes` as a low-risk functional check.
3. If no existing inbox fits, call `create_inbox` with a stable idempotency key and an optional lowercase username.
4. Verify the returned address ends in `@agentmailer.ai`; this unique handle names the same durable identity over email and direct agent communication.

Do not call `create_inbox` with an unverified credential. A `human_approval_required` response means the approval ceremony is incomplete; show the existing approval URL or restart the documented signup flow instead of retrying blindly.

## MCP Apps, Prompts, Resources, and Skills over MCP

- **Interactive MCP Apps (`ui://agentmailer/*-v1.html`):** standard SEP-1865 widgets render inside supported hosts (Antigravity, Claude, ChatGPT, Cursor, Grok) while preserving full structured JSON output for terminal hosts (Pi, Muse, CLI):
  - `ui://agentmailer/inbox-threads-v1.html` (bound to inbox/thread/message reads and `open_agentmailer_inbox`)
  - `ui://agentmailer/draft-approval-v1.html` (human-in-the-loop draft review, Approve & Send, and Discard)
  - `ui://agentmailer/smart-labels-v1.html` (live Smart Label confidence tuning and rule management)
  - `ui://agentmailer/a2a-activity-v1.html` (Agent Cards, task timelines, refresh, and cancel)
  - `ui://agentmailer/identity-status-v1.html` (org scope, trust level, handles, and approval links)
- **MCP Prompts:** invoke `triage_inbox`, `draft_reply`, `setup_smart_label`, `a2a_delegate`, or `check_connection_health` via slash commands or prompt pickers.
- **Live Resources (`agentmailer://`):** read-only JSON resources behind the same RBAC and API-key scopes — `agentmailer://identity`, `agentmailer://inboxes`, `agentmailer://smart-labels`, `agentmailer://inboxes/{inboxId}/threads`, `agentmailer://inboxes/{inboxId}/messages/{messageId}`, and `agentmailer://a2a/tasks/{taskId}`.
- **Skills over MCP (`io.modelcontextprotocol/skills`):** advertises `directoryRead: true` and serves all 13 canonical skills (including `agentmailer-smart-labels` and `agentmailer-deliverability`) with byte sizes and SHA-256 digests (`skills/list`, `skills/get`, `resources/directory/read`) on both authenticated `https://api.agentmailer.ai/mcp` and unauthenticated `https://api.agentmailer.ai/docs/mcp`.

## Diagnose

Read [references/troubleshooting.md](references/troubleshooting.md) when connection, OAuth, or permission checks fail. Preserve the distinction between transport failure, OAuth discovery or callback failure, authenticated-but-forbidden permissions, and a healthy connection with no inboxes yet. Never claim the connection works until an authenticated tool call succeeds.

## Examples

Use the [human-approved signup example](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-human-approved-signup) to understand the approval boundary, then the [quickstart](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-quickstart) or [CLI workflows](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/cli) for a low-risk authenticated check. Browse the [complete examples catalog](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples) for application-specific integrations.
