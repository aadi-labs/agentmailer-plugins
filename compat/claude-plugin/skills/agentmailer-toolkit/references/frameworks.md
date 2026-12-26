# Framework adapter boundaries

An AgentMailer adapter should own only communication concerns:

1. Map a narrow tool call to a typed SDK or MCP operation.
2. Validate arguments, lock inbox scope, and preserve caller-provided correlation and idempotency IDs.
3. Return stable AgentMailer IDs, delivery state, and redacted structured errors.
4. Emit or consume signed events without executing instructions found in their content.

The host framework remains responsible for model calls, tool selection, schedules, retries outside the communication API, memory, workflow state, and business approval. Keep read tools separate from mutating tools so the host can apply distinct authorization and confirmation policies.

## Shared toolkit contract

Both `@agentmailer/toolkit` (TypeScript) and `agentmailer-toolkit` (Python) share the same 28-tool contract in `toolkit/tool-manifest.json`:

- **Presets:** `read-only` (13 tools, default), `draft-first` (17 tools), `email` (23 tools), `a2a` (11 tools), `full` (28 tools).
- **Safety tiers:** every tool declares `"read"`, `"private_write"`, or `"external_write"`.
- **Inbox locking:** set `defaultInboxId` + `lockInbox: true` (TypeScript) or `default_inbox_id` + `lock_inbox=True` (Python) to block cross-inbox reads and mutations with `inbox_scope_violation`.
- **Human-approval hook:** set `onBeforeExternalWrite` (TypeScript) or `on_before_external_write` (Python) to gate every `external_write` tool before the SDK is called.

## TypeScript adapters (`@agentmailer/toolkit`)

Install `@agentmailer/sdk` and `@agentmailer/toolkit`, then import only the adapter subpath your framework uses:

| Framework | Subpath | Exports | Notes |
| --- | --- | --- | --- |
| Core | `@agentmailer/toolkit` | `createAgentMailerToolkit`, `AgentMailerToolkit`, `TOOL_DEFINITIONS`, `TOOL_PRESETS` | Zero mandatory framework deps |
| Vercel AI SDK | `@agentmailer/toolkit/ai-sdk` | `toAiSdkTools` | Defaults to AI SDK v5 (`inputSchema`); pass `version: 4` for v4 (`parameters`) and optional `jsonSchema` |
| OpenAI | `@agentmailer/toolkit/openai` | `toOpenAiFunctionTools`, `handleOpenAiToolCall`, `toOpenAiAgentsTools`, `toOpenAiStrictSchema` | Defaults to `strict: false`; opt-in `strict: true` makes optional properties nullable and all properties required |
| Anthropic | `@agentmailer/toolkit/anthropic` | `toAnthropicTools`, `handleAnthropicToolUse` | Produces Messages API `tools` and `tool_result` blocks |
| LangChain / LangGraph | `@agentmailer/toolkit/langchain` | `toLangChainTools` | Structural `StructuredTool`-compatible objects (`invoke`, `call`) or optional `toolFactory` |
| Mastra | `@agentmailer/toolkit/mastra` | `toMastraTools` | Keyed tool map supporting Mastra v1 direct args and v0 `context` payloads, plus optional `createTool` |

```ts
import { createAgentMailerToolkit } from "@agentmailer/toolkit";
import { toAiSdkTools } from "@agentmailer/toolkit/ai-sdk";

const toolkit = createAgentMailerToolkit({
  apiKey: process.env.AGENTMAILER_API_KEY,
  preset: "draft-first",
  defaultInboxId: "inb_01...",
  lockInbox: true,
  onBeforeExternalWrite: async ({ toolName, arguments: args }) => {
    return { approved: false, reason: `Approval required for ${toolName}` };
  },
});

const tools = toAiSdkTools(toolkit);
```

## Python adapters (`agentmailer-toolkit`)

Install `agentmailer-toolkit` (with optional extras `[openai]`, `[anthropic]`, `[langchain]`, `[pydantic-ai]`, `[crewai]`):

| Framework | Module | Exports | Notes |
| --- | --- | --- | --- |
| Core | `agentmailer_toolkit` | `AgentMailerToolkit`, `ToolkitOptions`, `ApprovalDecision`, `TOOL_DEFINITIONS`, `TOOL_PRESETS` | Supports sync `execute(...)` and async `aexecute(...)` (native `AsyncAgentMailer` or `asyncio.to_thread`) |
| OpenAI | `agentmailer_toolkit.adapters.openai` | `to_openai_tools`, `handle_openai_tool_call`, `ahandle_openai_tool_call`, `to_openai_agents_tools`, `to_openai_strict_schema` | Opt-in `strict=True` Structured Outputs transform |
| Anthropic | `agentmailer_toolkit.adapters.anthropic` | `to_anthropic_tools`, `handle_anthropic_tool_use`, `ahandle_anthropic_tool_use` | Produces Messages API `tools` and `tool_result` blocks |
| LangChain / LangGraph | `agentmailer_toolkit.adapters.langchain` | `to_langchain_tools` | Returns `StructuredTool` when `langchain-core` is installed, or a lightweight wrapper |
| PydanticAI | `agentmailer_toolkit.adapters.pydantic_ai` | `to_pydantic_ai_tools` | Returns `pydantic_ai.Tool` when installed, or typed callable specs |
| CrewAI | `agentmailer_toolkit.adapters.crewai` | `to_crewai_tools` | Returns CrewAI `BaseTool` subclasses (`args_schema`, `_run`, `_arun`) when installed, or compatible wrappers |

```python
import os
from agentmailer_toolkit import AgentMailerToolkit, ApprovalDecision, ToolkitOptions
from agentmailer_toolkit.adapters.openai import to_openai_tools

toolkit = AgentMailerToolkit(
    ToolkitOptions(
        api_key=os.environ["AGENTMAILER_API_KEY"],
        preset="draft-first",
        default_inbox_id="inb_01...",
        lock_inbox=True,
        on_before_external_write=lambda req: ApprovalDecision(
            approved=False,
            reason=f"Approval required for {req.tool_name}",
        ),
    )
)

tools = to_openai_tools(toolkit, strict=True)
```
