---
name: agentmailer-deliverability
description: Inspect outbound email deliverability health, per-domain bounce and complaint diagnostics, and org-wide recipient suppressions over MCP, REST, SDKs, and CLI.
---

# AgentMailer Deliverability & Suppressions

Use this skill to monitor outbound sending reputation, diagnose recipient-domain bounces or spam complaints, and manage the organization-wide suppression list before and after sending email.

## Automatic suppression & outbound guards

- **Org-wide auto-suppression:** AgentMailer automatically adds a recipient to the organization suppression list on **permanent (hard) bounces** (`hard_bounce`) and **spam complaints** (`complaint`). Transient (soft) bounces are logged for diagnostics without suppressing the address.
- **Pre-send fail-fast (`422 recipient_suppressed`):** every outbound send (`send`, `reply`, `replyAll`, `forward`, and `sendDraft`) checks all `to`, `cc`, and `bcc` recipients against the org suppression list and returns `422 recipient_suppressed` naming the exact suppressed addresses before queuing or sending.
- **Last-mile delivery guard:** scheduled or queued outbound messages re-check the suppression list right before dispatch so addresses suppressed while a message was waiting are rejected cleanly with `recipient_suppressed`.
- **Never work around a suppression silently:** when a send fails with `422 recipient_suppressed`, report the suppressed addresses and reason (`hard_bounce`, `complaint`, or `manual`) to the human owner. Do not remove a suppression or retry through another inbox without explicit human confirmation.

## Deliverability health workflow

1. Call `get_deliverability_summary` (or `GET /v1/deliverability?range=30d&podId=&inboxId=`) to inspect `healthStatus`, `rates`, `totals`, `domains`, and `recentFailures`.
2. Evaluate reputation health against standard email provider thresholds:
   - **Hard bounce rate:** healthy `< 2%`, warning `2%–5%`, critical `>= 5%`.
   - **Complaint rate:** healthy `< 0.05%`, warning `0.05%–0.1%`, critical `>= 0.1%`.
3. Inspect `domains` (top failing recipient domains with `topDiagnosticCode`) and `recentFailures` (SMTP status/diagnostic codes, bounce sub-type, complaint feedback type, UTC timestamp) to isolate failing destinations or dead addresses.
4. Call `list_suppressions` (`reason`, `query`, `limit`, `cursor`) to audit active org-wide suppressions.
5. Call `create_suppression` for manual opt-outs (`reason: "manual"` with an optional audit `note`). Confirm the exact target ID (`sup_...`) or email address with the human owner before calling `delete_suppression` to re-enable delivery.

## Permissions & API key scope

- **Read suppressions:** requires `lists:read` (allowed for unscoped, Pod-scoped, and inbox-scoped API keys).
- **Mutate suppressions (`create_suppression` / `delete_suppression`):** requires `lists:write` and an **unscoped organization credential** (Pod- or inbox-scoped API keys receive `403 api_key_scope_forbidden` because suppressions apply org-wide).
- **Deliverability summary:** requires `metrics:read`; Pod- and inbox-scoped keys are automatically constrained to their bound scope and receive `403` on cross-scope requests.

## Integration surfaces

- **MCP tools:** `get_deliverability_summary`, `list_suppressions`, `create_suppression`, `delete_suppression`.
- **REST API:** `GET /v1/deliverability`, `GET /v1/suppressions`, `POST /v1/suppressions`, `DELETE /v1/suppressions/{target}`.
- **SDKs:** `client.deliverability.summary(...)`, `client.suppressions.list(...)`, `create(...)`, `delete(target)`.
- **CLI:** `agentmailer deliverability summary ...` and `agentmailer suppressions list | create | delete ...`.

Read [references/deliverability-tools.md](references/deliverability-tools.md) for the full tool table, permissions, health thresholds, and error codes.

## Examples

Pair deliverability monitoring with the [GTM agent](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-gtm-agent), [support agent](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-support-agent), and [signed webhook consumer](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples/agentmailer-webhook-consumer), or browse the [complete examples catalog](https://github.com/aadi-labs/agentmailer-plugins/tree/main/examples) for Python, TypeScript, and CLI workflows.
