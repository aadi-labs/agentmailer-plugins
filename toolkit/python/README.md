# `agentmailer-toolkit`

Official Python Agent Framework Toolkit for [AgentMailer](https://agentmailer.ai) — covering Email, Draft Approval, AI Smart Labels, Deliverability/Suppressions, Contacts/Peer Routing, and A2A 1.0 with built-in safety presets, inbox scope locking, automatic idempotency, and in-process approval hooks.

Zero heavy framework dependencies: install `agentmailer-toolkit` alongside `agentmailer` and import only the adapter you need.

## Install

```bash
pip install agentmailer-toolkit
```

Optional framework extras:

```bash
pip install "agentmailer-toolkit[openai]"
pip install "agentmailer-toolkit[anthropic]"
pip install "agentmailer-toolkit[langchain]"
pip install "agentmailer-toolkit[pydantic-ai]"
pip install "agentmailer-toolkit[crewai]"
```

## Quick Start

```python
import os
from agentmailer_toolkit import AgentMailerToolkit, ApprovalDecision, ToolkitOptions

def approve_external_write(req):
    # Gate outbound email, suppressions, and A2A writes in your host runtime
    return ApprovalDecision(approved=True)

toolkit = AgentMailerToolkit(
    ToolkitOptions(
        api_key=os.environ["AGENTMAILER_API_KEY"],
        preset="draft-first",  # "read-only" (default) | "draft-first" | "email" | "a2a" | "full"
        default_inbox_id="inb_01...",
        lock_inbox=True,       # Prevents the model from targeting any other inbox
        caller_handle="support-agent",
        on_before_external_write=approve_external_write,
    )
)

# Synchronous execution
result = toolkit.execute("list_threads", {"limit": 10})

# Asynchronous execution (uses AsyncAgentMailer natively or asyncio.to_thread for sync clients)
# result = await toolkit.aexecute("list_threads", {"limit": 10})
```

## Safety Presets

| Preset | Tools | Scope |
|---|---|---|
| `read-only` *(default)* | 13 | Inboxes, threads, messages, Smart Labels, deliverability, suppressions, contacts, peer resolution, A2A Agent Cards & tasks (zero mutations) |
| `draft-first` | 17 | `read-only` + reversible private writes (`create_draft`, `update_draft`, `update_thread_state`, `update_thread_labels`) |
| `email` | 23 | `draft-first` + read-only `preview_smart_label` dry-run, outbound email (`send_email`, `reply_to_message`, `forward_message`, `send_draft`), and suppression writes (`create_suppression`) |
| `a2a` | 11 | A2A/peer read tools + `send_a2a_message` (locked to `SendMessage`), `update_a2a_task`, `call_external_a2a_agent`, `create_a2a_push_config`, `link_thread_to_a2a_context` |
| `full` | 28 | Union of all 28 non-destructive tools (excludes destructive deletes by design) |

Use `include_tools` (additive on top of `preset`) and `exclude_tools` (subtractive) for fine-grained control.

## Safety Guardrails

- **Strict JSON Schema 2020-12 validation:** Rejects unknown keys (`additionalProperties: false`), invalid types/enums, and out-of-range values before touching the SDK.
- **Cross-field semantic validation before approval:** Validates required A2A message content, HTTP/HTTPS callback URLs, authentication scheme requirements, and ISO 8601 timestamps during Step 2 so invalid payloads fail fast without triggering approval hooks.
- **Inbox scope locking (`lock_inbox=True`):** Locks required-inbox tools, pins optional-inbox tools (`list_smart_labels`, `preview_smart_label`, `get_deliverability_summary`, `resolve_peer`), and verifies thread ownership via `threads.get(default_inbox_id, thread_id)` before thread-ID-only mutations (`update_thread_labels`, `link_thread_to_a2a_context`).
- **Automatic idempotency:** Injects UUIDv4 `idempotencyKey` (for email/draft sends) and `messageId` (for A2A sends/updates) when omitted while preserving caller-supplied values for retries.
- **Approval hook (`on_before_external_write`):** Runs before any `external_write` tool executes. Sync `execute()` rejects async hooks cleanly instead of treating a coroutine as truthy; async `aexecute()` supports both sync and async hooks.
- **Credential redaction:** Strips API keys, `Bearer`/`Basic`/`Token` credentials, and auth headers from error messages.

## Framework Adapters

### OpenAI Chat Completions & Agents SDK (`agentmailer_toolkit.adapters.openai`)

```python
from agentmailer_toolkit import AgentMailerToolkit
from agentmailer_toolkit.adapters.openai import (
    handle_openai_tool_call,
    to_openai_agents_tools,
    to_openai_tools,
)

toolkit = AgentMailerToolkit(preset="email", default_inbox_id="inb_01...", lock_inbox=True)

# Chat Completions API (opt-in strict=True recursively transforms nested schemas)
tools = to_openai_tools(toolkit, strict=True)

# Inside your tool_calls loop:
# tool_message = handle_openai_tool_call(toolkit, tool_call, strict=True)

# OpenAI Agents SDK
agent_tools = to_openai_agents_tools(toolkit, strict=True)
```

### Anthropic Messages API (`agentmailer_toolkit.adapters.anthropic`)

```python
from agentmailer_toolkit import AgentMailerToolkit
from agentmailer_toolkit.adapters.anthropic import (
    handle_anthropic_tool_use,
    to_anthropic_tools,
)

toolkit = AgentMailerToolkit(preset="draft-first", default_inbox_id="inb_01...", lock_inbox=True)
tools = to_anthropic_tools(toolkit)

# Inside your tool_use loop:
# tool_result = handle_anthropic_tool_use(toolkit, tool_use_block)
```

### LangChain / LangGraph (`agentmailer_toolkit.adapters.langchain`)

```python
from agentmailer_toolkit import AgentMailerToolkit
from agentmailer_toolkit.adapters.langchain import to_langchain_tools

toolkit = AgentMailerToolkit(preset="read-only", default_inbox_id="inb_01...")
tools = to_langchain_tools(toolkit)
```

### PydanticAI (`agentmailer_toolkit.adapters.pydantic_ai`)

```python
from agentmailer_toolkit import AgentMailerToolkit
from agentmailer_toolkit.adapters.pydantic_ai import to_pydantic_ai_tools

toolkit = AgentMailerToolkit(preset="draft-first", default_inbox_id="inb_01...")
tools = to_pydantic_ai_tools(toolkit)
```

### CrewAI (`agentmailer_toolkit.adapters.crewai`)

```python
from agentmailer_toolkit import AgentMailerToolkit
from agentmailer_toolkit.adapters.crewai import to_crewai_tools

toolkit = AgentMailerToolkit(preset="read-only", default_inbox_id="inb_01...")
tools = to_crewai_tools(toolkit)
```

## License

MIT
