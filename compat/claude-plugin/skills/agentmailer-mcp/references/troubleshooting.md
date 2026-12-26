# MCP troubleshooting

## Public endpoints

- Authenticated MCP: `https://api.agentmailer.ai/mcp`
- Public Docs & Skills MCP (no auth required): `https://api.agentmailer.ai/docs/mcp`
- OAuth protected-resource metadata: `https://api.agentmailer.ai/.well-known/oauth-protected-resource`
- MCP Registry & Server Card: `https://api.agentmailer.ai/.well-known/mcp.json` and `https://api.agentmailer.ai/.well-known/mcp/server-card.json`
- Canonical signup and connection guide: `https://api.agentmailer.ai/llms.txt`
- AgentMailer authentication guide: `https://api.agentmailer.ai/auth.md`
- Documentation: `https://agentmailer.ai/docs`
- Support: `support@agentmailer.ai`

## Triage order

1. Confirm the configured URL is exactly `https://api.agentmailer.ai/mcp`. Use `https://api.agentmailer.ai/docs/mcp` only for unauthenticated documentation search and `io.modelcontextprotocol/skills` discovery.
2. Confirm the client supports remote Streamable HTTP and OAuth discovery. An unauthenticated `POST /mcp` returns `401` with a `WWW-Authenticate` header pointing to protected-resource metadata — that is expected before login.
3. Reconnect or clear only the AgentMailer connection when authorization is stale. Do not delete unrelated client credentials.
4. Call `auth_me` (or run the `check_connection_health` prompt). A success proves authentication and reports organization scope, trust level, and granted permissions.
5. Confirm `auth_me` reports a trusted identity before inbox creation. If not, complete human approval using the existing approval URL or the signup sequence in `llms.txt`.
6. Call `list_inboxes`. An empty result is valid and is not a transport failure.
7. If a tool or `agentmailer://` resource returns `forbidden` (`403`), compare the requested operation with the permissions returned by `auth_me` (for example `labels:read` + `messages:read` for `preview_smart_label`, `metrics:read` for `get_deliverability_summary`, unscoped org credentials + `lists:write` for `create_suppression` / `delete_suppression`, or Pod/inbox API-key scope limits); do not retry with guessed resource identifiers.
8. If an outbound send returns `422 recipient_suppressed`, inspect `list_suppressions` and report the suppressed recipients and reason (`hard_bounce`, `complaint`, or `manual`) rather than retrying or removing the suppression without human confirmation.
9. If an MCP App (`ui://agentmailer/*-v1.html`) does not render in a terminal or headless client (such as Pi, Muse, or Codex CLI), continue normally — every tool still returns complete JSON text and `structuredContent`.

Treat `401` as missing or invalid authentication and `403` as authenticated but unauthorized. `human_approval_required` specifically means the approval ceremony is incomplete. Do not expose access tokens, authorization headers, approval codes, or reviewer credentials in diagnostics.
