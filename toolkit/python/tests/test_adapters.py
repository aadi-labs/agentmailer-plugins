from __future__ import annotations

import asyncio
import copy
import json
import sys
import types
import unittest
from pathlib import Path
from types import SimpleNamespace
from typing import Any
from unittest.mock import patch

from agentmailer_toolkit import AgentMailerToolkit
from agentmailer_toolkit.adapters.anthropic import (
    ahandle_anthropic_tool_use,
    handle_anthropic_tool_use,
    to_anthropic_tools,
)
from agentmailer_toolkit.adapters.crewai import to_crewai_tools
from agentmailer_toolkit.adapters.langchain import to_langchain_tools
from agentmailer_toolkit.adapters.openai import (
    ahandle_openai_tool_call,
    handle_openai_tool_call,
    to_openai_agents_tools,
    to_openai_strict_schema,
    to_openai_tools,
)
from agentmailer_toolkit.adapters.pydantic_ai import to_pydantic_ai_tools

_TESTS_DIR = str(Path(__file__).resolve().parent)
if _TESTS_DIR not in sys.path:
    sys.path.insert(0, _TESTS_DIR)

from test_toolkit import make_async_mock_client, make_sync_mock_client


def assert_strict_invariants(test_case: unittest.TestCase, schema: dict[str, Any], path: str = "$") -> None:
    test_case.assertNotIn("minLength", schema, f"minLength forbidden at {path}")
    test_case.assertNotIn("maxLength", schema, f"maxLength forbidden at {path}")

    schema_type = schema.get("type")
    is_object = (
        schema_type == "object"
        or (isinstance(schema_type, list) and "object" in schema_type)
        or "properties" in schema
    )
    if is_object:
        test_case.assertIs(schema.get("additionalProperties"), False, f"additionalProperties must be False at {path}")
        props = schema.get("properties", {})
        test_case.assertEqual(set(schema.get("required", [])), set(props.keys()), f"all props required at {path}")
        for key, child in props.items():
            assert_strict_invariants(test_case, child, f"{path}.{key}")
    else:
        if "enum" not in schema:
            test_case.assertIn("type", schema, f"explicit type required at {path}")
        if "items" in schema:
            assert_strict_invariants(test_case, schema["items"], f"{path}[]")


class TestOpenAIAdapter(unittest.TestCase):
    def test_strict_schema_recursive_invariants_on_all_28_tools(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(client=client, preset="full", default_inbox_id="inb_1")

        # Verify canonical schema is NOT mutated
        send_a2a = tk.get_tool("send_a2a_message")
        assert send_a2a is not None
        before = copy.deepcopy(send_a2a.input_schema)

        strict_tools = to_openai_tools(tk, strict=True)
        self.assertEqual(len(strict_tools), 28)
        self.assertEqual(send_a2a.input_schema, before)

        for entry in strict_tools:
            self.assertEqual(entry["type"], "function")
            fn = entry["function"]
            self.assertIs(fn["strict"], True)
            assert_strict_invariants(self, fn["parameters"], fn["name"])

        # Specifically check A2A_PART_SCHEMA untyped `data` property & optional enum nullable
        strict_a2a = to_openai_strict_schema(send_a2a.input_schema)
        part_props = strict_a2a["properties"]["parts"]["items"]["properties"]
        self.assertEqual(part_props["data"]["type"], ["string", "number", "boolean", "null"])

        list_threads = tk.get_tool("list_threads")
        assert list_threads is not None
        strict_threads = to_openai_strict_schema(list_threads.input_schema)
        self.assertIn(None, strict_threads["properties"]["direction"]["enum"])
        self.assertIn("null", strict_threads["properties"]["direction"]["type"])

    def test_non_strict_default_and_handle_openai_tool_call(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(client=client, preset="email", default_inbox_id="inb_1")

        tools = to_openai_tools(tk)
        self.assertEqual(len(tools), 23)
        self.assertIs(tools[0]["function"]["strict"], False)

        # Dict tool call with strict=True strips null optionals
        msg = handle_openai_tool_call(
            tk,
            {
                "id": "call_1",
                "type": "function",
                "function": {
                    "name": "list_threads",
                    "arguments": json.dumps(
                        {
                            "inboxId": None,
                            "limit": 5,
                            "pageToken": None,
                            "label": None,
                            "query": None,
                            "before": None,
                            "after": None,
                            "direction": None,
                            "unreadOnly": None,
                            "starredOnly": None,
                            "includeArchived": None,
                        }
                    ),
                },
            },
            strict=True,
        )
        self.assertEqual(msg["role"], "tool")
        self.assertEqual(msg["tool_call_id"], "call_1")
        payload = json.loads(msg["content"])
        self.assertTrue(payload["ok"])
        client.threads.list.assert_called_once_with("inb_1", limit=5)

        # Required field set to null must still fail even when strict=True
        req_null = handle_openai_tool_call(
            tk,
            SimpleNamespace(
                id="call_2",
                function=SimpleNamespace(
                    name="get_thread",
                    arguments=json.dumps({"inboxId": None, "threadId": None}),
                ),
            ),
            strict=True,
        )
        req_payload = json.loads(req_null["content"])
        self.assertFalse(req_payload["ok"])
        self.assertEqual(req_payload["error"]["code"], "invalid_arguments")

        # Malformed JSON returns structured invalid_arguments
        bad_json = handle_openai_tool_call(
            tk,
            {"id": "call_3", "function": {"name": "list_inboxes", "arguments": "{bad"}},
        )
        bad_payload = json.loads(bad_json["content"])
        self.assertFalse(bad_payload["ok"])
        self.assertEqual(bad_payload["error"]["code"], "invalid_arguments")

        # Async helper
        async_client = make_async_mock_client()
        async_tk = AgentMailerToolkit(async_client=async_client, preset="read-only")
        async_msg = asyncio.run(
            ahandle_openai_tool_call(
                async_tk,
                {"id": "call_4", "function": {"name": "list_inboxes", "arguments": "{}"}},
            )
        )
        self.assertTrue(json.loads(async_msg["content"])["ok"])
        async_client.inboxes.list.assert_awaited_once()

    def test_openai_agents_tools_fallback_and_factory_and_injected_sdk(self) -> None:
        async_client = make_async_mock_client()
        tk = AgentMailerToolkit(async_client=async_client, preset="read-only", default_inbox_id="inb_1")

        # Fallback wrapper (no openai-agents installed)
        fallback_tools = to_openai_agents_tools(tk, strict=True)
        self.assertEqual(len(fallback_tools), 13)
        list_threads_tool = next(t for t in fallback_tools if t.name == "list_threads")
        self.assertIs(list_threads_tool.strict_json_schema, True)
        out = asyncio.run(
            list_threads_tool.on_invoke_tool(None, json.dumps({"limit": 3, "inboxId": None}))
        )
        self.assertTrue(json.loads(out)["ok"])
        async_client.threads.list.assert_awaited_once_with("inb_1", limit=3)

        # ainvoke must NOT coerce falsy non-None arguments ([], False, 0) to {}
        for bad_arg in ([], False, 0):
            sync_bad = json.loads(list_threads_tool.invoke(bad_arg))
            async_bad = json.loads(asyncio.run(list_threads_tool.ainvoke(bad_arg)))
            self.assertFalse(sync_bad["ok"], f"sync invoke({bad_arg!r}) must fail")
            self.assertEqual(sync_bad["error"]["code"], "invalid_arguments")
            self.assertFalse(async_bad["ok"], f"async ainvoke({bad_arg!r}) must fail")
            self.assertEqual(async_bad["error"]["code"], "invalid_arguments")

        # Custom tool_factory
        factory_tools = to_openai_agents_tools(
            tk,
            tool_factory=lambda spec: {"custom": spec["name"], "strict": spec["strict_json_schema"]},
        )
        self.assertEqual(factory_tools[0]["custom"], "list_inboxes")
        self.assertIs(factory_tools[0]["strict"], False)

        # Injected mock `agents` module
        class MockFunctionTool:
            def __init__(self, **kwargs: Any) -> None:
                self.__dict__.update(kwargs)

        fake_agents = types.ModuleType("agents")
        fake_agents.FunctionTool = MockFunctionTool  # type: ignore[attr-defined]
        with patch.dict(sys.modules, {"agents": fake_agents}):
            sdk_tools = to_openai_agents_tools(tk, strict=True)
        self.assertIsInstance(sdk_tools[0], MockFunctionTool)
        self.assertEqual(sdk_tools[0].name, "list_inboxes")
        self.assertIs(sdk_tools[0].strict_json_schema, True)


class TestAnthropicAdapter(unittest.TestCase):
    def test_to_anthropic_tools_and_handle_tool_use(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(client=client, preset="read-only", default_inbox_id="inb_1")

        tools = to_anthropic_tools(tk)
        self.assertEqual(len(tools), 13)
        self.assertIn("input_schema", tools[0])

        ok_block = handle_anthropic_tool_use(
            tk,
            {"type": "tool_use", "id": "toolu_1", "name": "list_inboxes", "input": {"limit": 2}},
        )
        self.assertEqual(ok_block["type"], "tool_result")
        self.assertEqual(ok_block["tool_use_id"], "toolu_1")
        self.assertNotIn("is_error", ok_block)
        self.assertTrue(json.loads(ok_block["content"])["ok"])

        err_block = handle_anthropic_tool_use(
            tk,
            SimpleNamespace(id="toolu_2", name="send_email", input={"to": ["a@example.com"]}),
        )
        self.assertEqual(err_block["type"], "tool_result")
        self.assertEqual(err_block["tool_use_id"], "toolu_2")
        self.assertIs(err_block["is_error"], True)
        self.assertEqual(json.loads(err_block["content"])["error"]["code"], "tool_not_allowed")

        # Async helper
        async_client = make_async_mock_client()
        async_tk = AgentMailerToolkit(async_client=async_client, preset="read-only")
        async_block = asyncio.run(
            ahandle_anthropic_tool_use(
                async_tk,
                {"id": "toolu_3", "name": "list_inboxes", "input": {}},
            )
        )
        self.assertTrue(json.loads(async_block["content"])["ok"])


class TestLangChainAdapter(unittest.TestCase):
    def test_fallback_factory_and_injected_langchain_core(self) -> None:
        client = make_sync_mock_client()
        async_client = make_async_mock_client()
        tk = AgentMailerToolkit(client=client, async_client=async_client, preset="read-only", default_inbox_id="inb_1")

        tools = to_langchain_tools(tk)
        self.assertEqual(len(tools), 13)
        list_threads = next(t for t in tools if t.name == "list_threads")

        # Direct dict invoke
        res_str = list_threads.invoke({"limit": 4})
        self.assertTrue(json.loads(res_str)["ok"])
        client.threads.list.assert_called_once_with("inb_1", limit=4)

        # LangChain tool_call envelope + async ainvoke
        res_async = asyncio.run(
            list_threads.ainvoke({"type": "tool_call", "name": "list_threads", "args": {"limit": 6}})
        )
        self.assertTrue(json.loads(res_async)["ok"])
        async_client.threads.list.assert_awaited_once_with("inb_1", limit=6)

        # Custom tool_factory
        built = to_langchain_tools(tk, tool_factory=lambda spec: (spec["name"], spec["args_schema"]))
        self.assertEqual(built[0][0], "list_inboxes")

        # Injected mock langchain_core.tools.StructuredTool
        class MockStructuredTool:
            def __init__(self, **kwargs: Any) -> None:
                self.__dict__.update(kwargs)

        fake_lc_core = types.ModuleType("langchain_core")
        fake_lc_tools = types.ModuleType("langchain_core.tools")
        fake_lc_tools.StructuredTool = MockStructuredTool  # type: ignore[attr-defined]
        with patch.dict(
            sys.modules,
            {"langchain_core": fake_lc_core, "langchain_core.tools": fake_lc_tools},
        ):
            sdk_tools = to_langchain_tools(tk)
        self.assertIsInstance(sdk_tools[0], MockStructuredTool)
        self.assertEqual(sdk_tools[0].name, "list_inboxes")


class TestPydanticAIAdapter(unittest.TestCase):
    def test_fallback_factory_and_injected_pydantic_ai(self) -> None:
        async_client = make_async_mock_client()
        tk = AgentMailerToolkit(async_client=async_client, preset="read-only", default_inbox_id="inb_1")

        tools = to_pydantic_ai_tools(tk)
        self.assertEqual(len(tools), 13)
        get_thread = next(t for t in tools if t.name == "get_thread")
        res_str = asyncio.run(get_thread.ainvoke({"threadId": "thr_9"}))
        self.assertTrue(json.loads(res_str)["ok"])
        async_client.threads.get.assert_awaited_once_with("inb_1", "thr_9")

        # Custom tool_factory
        custom = to_pydantic_ai_tools(tk, tool_factory=lambda spec: spec["name"])
        self.assertEqual(custom[0], "list_inboxes")

        # Injected mock pydantic_ai.Tool
        class MockPydanticTool:
            def __init__(self, **kwargs: Any) -> None:
                self.__dict__.update(kwargs)

            @classmethod
            def from_schema(cls, **kwargs: Any) -> "MockPydanticTool":
                return cls(via="from_schema", **kwargs)

        fake_pydantic_ai = types.ModuleType("pydantic_ai")
        fake_pydantic_ai.Tool = MockPydanticTool  # type: ignore[attr-defined]
        with patch.dict(sys.modules, {"pydantic_ai": fake_pydantic_ai}):
            sdk_tools = to_pydantic_ai_tools(tk)
        self.assertIsInstance(sdk_tools[0], MockPydanticTool)
        self.assertEqual(sdk_tools[0].via, "from_schema")
        self.assertEqual(sdk_tools[0].name, "list_inboxes")


class TestCrewAIAdapter(unittest.TestCase):
    def test_fallback_factory_and_injected_crewai(self) -> None:
        client = make_sync_mock_client()
        async_client = make_async_mock_client()
        tk = AgentMailerToolkit(
            client=client,
            async_client=async_client,
            preset="full",
            default_inbox_id="inb_1",
        )

        # Fallback wrapper when neither crewai nor pydantic is installed
        tools = to_crewai_tools(tk)
        self.assertEqual(len(tools), 28)
        get_msg = next(t for t in tools if t.name == "get_message")
        res_str = get_msg.run(messageId="msg_7")
        self.assertTrue(json.loads(res_str)["ok"])
        client.messages.get.assert_called_once_with("inb_1", "msg_7")

        # Ensure passing `_name` kwarg cannot hijack which tool executes
        hijack = json.loads(get_msg.run(_name="send_email", messageId="msg_7"))
        self.assertFalse(hijack["ok"])
        self.assertEqual(hijack["tool"], "get_message")
        self.assertEqual(hijack["error"]["code"], "invalid_arguments")

        # Custom tool_factory
        custom = to_crewai_tools(tk, tool_factory=lambda spec: spec["name"])
        self.assertEqual(custom[0], "list_inboxes")

        # Injected mock crewai.tools.BaseTool + mock pydantic (create_model + Field + ConfigDict)
        class MockBaseTool:
            name: str = ""
            description: str = ""
            args_schema: Any = None

            def __init__(self, **kwargs: Any) -> None:
                for k, v in kwargs.items():
                    setattr(self, k, v)

            def run(self, **kwargs: Any) -> Any:
                return self._run(**kwargs)  # type: ignore[attr-defined]

            async def arun(self, **kwargs: Any) -> Any:
                return await self._arun(**kwargs)  # type: ignore[attr-defined]

        def mock_field(default: Any = ..., **kwargs: Any) -> dict[str, Any]:
            return {"default": default, **kwargs}

        def mock_config_dict(**kwargs: Any) -> dict[str, Any]:
            return dict(kwargs)

        def mock_create_model(model_name: str, **fields: Any) -> type:
            config = fields.pop("__config__", None)
            return type(
                model_name,
                (),
                {
                    "__pydantic_fields__": fields,
                    "__pydantic_config__": config,
                },
            )

        fake_crewai = types.ModuleType("crewai")
        fake_crewai_tools = types.ModuleType("crewai.tools")
        fake_crewai_tools.BaseTool = MockBaseTool  # type: ignore[attr-defined]
        fake_pydantic = types.ModuleType("pydantic")
        fake_pydantic.create_model = mock_create_model  # type: ignore[attr-defined]
        fake_pydantic.Field = mock_field  # type: ignore[attr-defined]
        fake_pydantic.ConfigDict = mock_config_dict  # type: ignore[attr-defined]

        with patch.dict(
            sys.modules,
            {
                "crewai": fake_crewai,
                "crewai.tools": fake_crewai_tools,
                "pydantic": fake_pydantic,
            },
        ):
            sdk_tools = to_crewai_tools(tk)

        self.assertEqual(len(sdk_tools), 28)
        list_inboxes_tool = sdk_tools[0]
        self.assertIsInstance(list_inboxes_tool, MockBaseTool)
        self.assertEqual(list_inboxes_tool.name, "list_inboxes")
        self.assertIsNotNone(list_inboxes_tool.args_schema)
        self.assertEqual(list_inboxes_tool.args_schema.__name__, "ListInboxesInput")
        self.assertEqual(list_inboxes_tool.args_schema.__pydantic_config__, {"extra": "forbid"})

        # Inspect generated args_schema on a tool with required + optional + enum + list fields
        send_email_tool = next(t for t in sdk_tools if t.name == "send_email")
        send_fields = send_email_tool.args_schema.__pydantic_fields__
        # Required `to: list[str]` with Ellipsis default and description
        to_type, to_meta = send_fields["to"]
        self.assertEqual(to_type, list[str])
        self.assertIs(to_meta["default"], ...)
        self.assertIn("Recipient", to_meta["description"])
        # Optional `subject: Optional[str]` with default=None and description
        subj_type, subj_meta = send_fields["subject"]
        self.assertEqual(subj_type, str | None)
        self.assertIsNone(subj_meta["default"])
        self.assertIn("subject", subj_meta["description"].lower())

        # Inspect enum field on list_threads
        list_threads_tool = next(t for t in sdk_tools if t.name == "list_threads")
        dir_type, dir_meta = list_threads_tool.args_schema.__pydantic_fields__["direction"]
        self.assertIn("inbound", str(dir_type))
        self.assertIn("outbound", str(dir_type))
        self.assertIsNone(dir_meta["default"])

        # Sync `_run` works and cleanly strips optional None defaults supplied by Pydantic
        sync_out = list_threads_tool.run(limit=5, pageToken=None, label=None)
        self.assertTrue(json.loads(sync_out)["ok"])
        client.threads.list.assert_called_once_with("inb_1", limit=5)

        # Async `_arun` is wired and natively awaits async_client
        async_out = asyncio.run(list_threads_tool.arun(limit=8, pageToken=None))
        self.assertTrue(json.loads(async_out)["ok"])
        async_client.threads.list.assert_awaited_once_with("inb_1", limit=8)

        # Nested Pydantic BaseModel instances (v2 model_dump & v1 dict) in parts/artifacts
        class MockPydanticV2Model:
            def __init__(self, **data: Any) -> None:
                self._data = data

            def model_dump(self, *, exclude_none: bool = False) -> dict[str, Any]:
                if exclude_none:
                    return {k: v for k, v in self._data.items() if v is not None}
                return dict(self._data)

        class MockPydanticV1Model:
            def __init__(self, **data: Any) -> None:
                self._data = data

            def dict(self, *, exclude_none: bool = False) -> dict[str, Any]:
                if exclude_none:
                    return {k: v for k, v in self._data.items() if v is not None}
                return dict(self._data)

        send_a2a_tool = next(t for t in sdk_tools if t.name == "send_a2a_message")
        v2_part = MockPydanticV2Model(text="Hello from CrewAI", url=None, mediaType="text/plain")
        sync_a2a = json.loads(
            send_a2a_tool.run(
                handle="peer-agent",
                text=None,
                parts=[v2_part],
                messageId="crew-msg-1",
            )
        )
        self.assertTrue(sync_a2a["ok"], sync_a2a)
        client.a2a.send_task.assert_called_once()
        self.assertEqual(
            client.a2a.send_task.call_args.kwargs["params"]["message"]["parts"],
            [{"text": "Hello from CrewAI", "mediaType": "text/plain"}],
        )

        update_a2a_tool = next(t for t in sdk_tools if t.name == "update_a2a_task")
        nested_artifact = MockPydanticV2Model(
            artifactId="art_99",
            name="Summary",
            description=None,
            parts=(MockPydanticV1Model(text="Result body", mediaType="text/markdown", raw=None),),
        )
        async_a2a = json.loads(
            asyncio.run(
                update_a2a_tool.arun(
                    taskId="tsk_99",
                    state="TASK_STATE_COMPLETED",
                    text=None,
                    parts=[MockPydanticV1Model(text="Finished", url=None)],
                    artifacts=[nested_artifact],
                    messageId="crew-upd-1",
                )
            )
        )
        self.assertTrue(async_a2a["ok"], async_a2a)
        async_client.a2a.update_task.assert_awaited_once_with(
            "tsk_99",
            state="TASK_STATE_COMPLETED",
            message={
                "message_id": "crew-upd-1",
                "role": "ROLE_AGENT",
                "parts": [{"text": "Finished"}],
            },
            artifacts=[
                {
                    "artifact_id": "art_99",
                    "name": "Summary",
                    "parts": [{"text": "Result body", "media_type": "text/markdown"}],
                }
            ],
        )


if __name__ == "__main__":
    unittest.main()
