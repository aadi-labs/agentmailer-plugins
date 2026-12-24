from __future__ import annotations

import asyncio
import datetime as dt
import json
import os
import re
import unittest
import warnings
from pathlib import Path
from types import SimpleNamespace
from typing import Any
from unittest.mock import AsyncMock, MagicMock

from agentmailer_toolkit import (
    TOOL_DEFINITIONS,
    TOOL_PRESETS,
    AgentMailerToolkit,
    ApprovalDecision,
    ExternalWriteApprovalRequest,
    ToolkitOptions,
    redact_secrets,
    validate_tool_arguments,
)

MANIFEST_PATH = Path(__file__).resolve().parents[2] / "tool-manifest.json"
UUID_V4_RE = re.compile(
    r"^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$",
    re.IGNORECASE,
)


def make_sync_mock_client() -> SimpleNamespace:
    def _thread_get(inbox_id: str, thread_id: str) -> dict[str, Any]:
        return {
            "thread": {
                "id": thread_id,
                "inbox_id": inbox_id,
                "subject": "Hello",
            },
            "messages": [],
        }

    return SimpleNamespace(
        inboxes=SimpleNamespace(list=MagicMock(return_value={"inboxes": [{"id": "inb_1"}]})),
        threads=SimpleNamespace(
            list=MagicMock(return_value={"threads": [{"id": "thr_1"}]}),
            get=MagicMock(side_effect=_thread_get),
            update_state=MagicMock(return_value={"updated": True}),
        ),
        messages=SimpleNamespace(
            list=MagicMock(return_value={"messages": [{"id": "msg_1"}]}),
            get=MagicMock(return_value={"message": {"id": "msg_1"}}),
            send=MagicMock(return_value={"message_id": "msg_sent_1"}),
            reply=MagicMock(return_value={"message_id": "msg_reply_1"}),
            forward=MagicMock(return_value={"message_id": "msg_fwd_1"}),
        ),
        drafts=SimpleNamespace(
            create=MagicMock(return_value={"draft": {"id": "drf_1"}}),
            update=MagicMock(return_value={"draft": {"id": "drf_1", "version": 2}}),
            send=MagicMock(return_value={"message_id": "msg_from_draft_1"}),
        ),
        labels=SimpleNamespace(
            update_thread=MagicMock(return_value={"thread_id": "thr_1", "labels": ["vip"]}),
        ),
        smart_labels=SimpleNamespace(
            list=MagicMock(return_value={"smart_labels": []}),
            preview=MagicMock(return_value={"samples": []}),
        ),
        deliverability=SimpleNamespace(
            summary=MagicMock(return_value={"health_status": "healthy"}),
        ),
        suppressions=SimpleNamespace(
            list=MagicMock(return_value={"suppressions": []}),
            create=MagicMock(return_value={"suppression": {"id": "sup_1"}}),
        ),
        contacts=SimpleNamespace(
            lookup=MagicMock(return_value={"contacts": []}),
        ),
        peers=SimpleNamespace(
            resolve=MagicMock(return_value={"reachability": "a2a"}),
        ),
        a2a=SimpleNamespace(
            get_agent_card=MagicMock(return_value={"name": "Peer Agent", "skills": []}),
            list_tasks=MagicMock(return_value={"tasks": []}),
            get_task=MagicMock(return_value={"task": {"id": "tsk_1"}}),
            send_task=MagicMock(return_value={"jsonrpc": "2.0", "result": {"id": "tsk_1"}}),
            update_task=MagicMock(return_value={"task": {"id": "tsk_1", "state": "TASK_STATE_COMPLETED"}}),
            call_external=MagicMock(return_value={"task": {"id": "tsk_ext_1"}}),
            create_push_config=MagicMock(return_value={"push_config": {"id": "pc_1"}}),
        ),
        conversation_links=SimpleNamespace(
            create=MagicMock(return_value={"link": {"id": "lnk_1"}}),
        ),
    )


def make_async_mock_client() -> SimpleNamespace:
    async def _thread_get(inbox_id: str, thread_id: str) -> dict[str, Any]:
        return {
            "thread": {
                "id": thread_id,
                "inbox_id": inbox_id,
                "subject": "Hello",
            },
            "messages": [],
        }

    return SimpleNamespace(
        inboxes=SimpleNamespace(list=AsyncMock(return_value={"inboxes": [{"id": "inb_1"}]})),
        threads=SimpleNamespace(
            list=AsyncMock(return_value={"threads": [{"id": "thr_1"}]}),
            get=AsyncMock(side_effect=_thread_get),
            update_state=AsyncMock(return_value={"updated": True}),
        ),
        messages=SimpleNamespace(
            list=AsyncMock(return_value={"messages": [{"id": "msg_1"}]}),
            get=AsyncMock(return_value={"message": {"id": "msg_1"}}),
            send=AsyncMock(return_value={"message_id": "msg_sent_1"}),
            reply=AsyncMock(return_value={"message_id": "msg_reply_1"}),
            forward=AsyncMock(return_value={"message_id": "msg_fwd_1"}),
        ),
        drafts=SimpleNamespace(
            create=AsyncMock(return_value={"draft": {"id": "drf_1"}}),
            update=AsyncMock(return_value={"draft": {"id": "drf_1", "version": 2}}),
            send=AsyncMock(return_value={"message_id": "msg_from_draft_1"}),
        ),
        labels=SimpleNamespace(
            update_thread=AsyncMock(return_value={"thread_id": "thr_1", "labels": ["vip"]}),
        ),
        smart_labels=SimpleNamespace(
            list=AsyncMock(return_value={"smart_labels": []}),
            preview=AsyncMock(return_value={"samples": []}),
        ),
        deliverability=SimpleNamespace(
            summary=AsyncMock(return_value={"health_status": "healthy"}),
        ),
        suppressions=SimpleNamespace(
            list=AsyncMock(return_value={"suppressions": []}),
            create=AsyncMock(return_value={"suppression": {"id": "sup_1"}}),
        ),
        contacts=SimpleNamespace(
            lookup=AsyncMock(return_value={"contacts": []}),
        ),
        peers=SimpleNamespace(
            resolve=AsyncMock(return_value={"reachability": "a2a"}),
        ),
        a2a=SimpleNamespace(
            get_agent_card=AsyncMock(return_value={"name": "Peer Agent", "skills": []}),
            list_tasks=AsyncMock(return_value={"tasks": []}),
            get_task=AsyncMock(return_value={"task": {"id": "tsk_1"}}),
            send_task=AsyncMock(return_value={"jsonrpc": "2.0", "result": {"id": "tsk_1"}}),
            update_task=AsyncMock(return_value={"task": {"id": "tsk_1", "state": "TASK_STATE_COMPLETED"}}),
            call_external=AsyncMock(return_value={"task": {"id": "tsk_ext_1"}}),
            create_push_config=AsyncMock(return_value={"push_config": {"id": "pc_1"}}),
        ),
        conversation_links=SimpleNamespace(
            create=AsyncMock(return_value={"link": {"id": "lnk_1"}}),
        ),
    )


class TestManifestParity(unittest.TestCase):
    def test_manifest_matches_python_definitions_and_presets_100_percent(self) -> None:
        manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))
        self.assertEqual(len(manifest["tools"]), 28)
        self.assertEqual(len(TOOL_DEFINITIONS), 28)

        exported_presets = {k: list(v) for k, v in TOOL_PRESETS.items()}
        self.assertEqual(exported_presets, manifest["presets"])

        exported_tools = [
            {
                "name": tool.name,
                "description": tool.description,
                "safetyTier": tool.safety_tier,
                "presets": list(tool.presets),
                "inputSchema": tool.input_schema,
            }
            for tool in TOOL_DEFINITIONS
        ]
        self.assertEqual(exported_tools, manifest["tools"])


class TestPresetsAndConfiguration(unittest.TestCase):
    def test_presets_counts_and_default_read_only(self) -> None:
        client = make_sync_mock_client()
        default_tk = AgentMailerToolkit(ToolkitOptions(client=client))
        self.assertEqual(len(default_tk.get_tools()), 13)
        self.assertEqual(default_tk.get_tool_names(), list(TOOL_PRESETS["read-only"]))

        self.assertEqual(len(AgentMailerToolkit(client=client, preset="read-only").get_tools()), 13)
        self.assertEqual(len(AgentMailerToolkit(client=client, preset="draft-first").get_tools()), 17)
        self.assertEqual(len(AgentMailerToolkit(client=client, preset="email").get_tools()), 23)
        self.assertEqual(len(AgentMailerToolkit(client=client, preset="a2a").get_tools()), 11)
        self.assertEqual(len(AgentMailerToolkit(client=client, preset="full").get_tools()), 28)

    def test_include_and_exclude_tools(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(
            client=client,
            preset="read-only",
            include_tools=["create_draft"],
            exclude_tools=["list_suppressions"],
        )
        names = tk.get_tool_names()
        self.assertEqual(len(names), 13)
        self.assertIn("create_draft", names)
        self.assertNotIn("list_suppressions", names)
        self.assertTrue(tk.has_tool("create_draft"))
        self.assertFalse(tk.has_tool("list_suppressions"))
        self.assertIsNotNone(tk.get_tool("create_draft"))
        self.assertIsNone(tk.get_tool("list_suppressions"))

    def test_rejects_disallowed_or_unknown_tools(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(client=client, preset="read-only")

        disallowed = tk.execute("send_email", {"inboxId": "inb_1", "to": ["a@example.com"]})
        self.assertFalse(disallowed.ok)
        assert disallowed.error is not None
        self.assertEqual(disallowed.error.code, "tool_not_allowed")

        unknown = tk.execute("delete_inbox", {"inboxId": "inb_1"})
        self.assertFalse(unknown.ok)
        assert unknown.error is not None
        self.assertEqual(unknown.error.code, "tool_not_allowed")
        client.messages.send.assert_not_called()

    def test_invalid_constructor_options(self) -> None:
        client = make_sync_mock_client()
        with self.assertRaises(ValueError):
            AgentMailerToolkit(client=client, lock_inbox=True)
        with self.assertRaises(ValueError):
            AgentMailerToolkit(client=client, preset="nonexistent")  # type: ignore[arg-type]
        with self.assertRaises(ValueError):
            AgentMailerToolkit(client=client, include_tools=["does_not_exist"])

        prev = os.environ.pop("AGENTMAILER_API_KEY", None)
        try:
            with self.assertRaises(ValueError):
                AgentMailerToolkit(api_key="")
        finally:
            if prev is not None:
                os.environ["AGENTMAILER_API_KEY"] = prev


class TestStrictSchemaValidator(unittest.TestCase):
    SCHEMA: dict[str, Any] = {
        "type": "object",
        "additionalProperties": False,
        "properties": {
            "email": {"type": "string", "minLength": 1, "maxLength": 50},
            "limit": {"type": "integer", "minimum": 1, "maximum": 50},
            "minConfidence": {"type": "number", "minimum": 0, "maximum": 1},
            "direction": {"type": "string", "enum": ["inbound", "outbound"]},
            "tags": {"type": "array", "minItems": 1, "items": {"type": "string"}},
            "note": {"type": "string"},
            "nested": {
                "type": "object",
                "additionalProperties": False,
                "properties": {
                    "req": {"type": "string"},
                    "opt": {"type": "string"},
                },
                "required": ["req"],
            },
        },
        "required": ["email"],
    }

    def test_rejects_invalid_inputs_and_booleans_for_numbers(self) -> None:
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "extra": 1}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": ""}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "x" * 51}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "limit": 1.5}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "limit": True}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "minConfidence": False}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "limit": 0}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "limit": 51}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "minConfidence": 1.2}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "direction": "other"}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "tags": []}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "tags": [123]}).valid)
        self.assertFalse(validate_tool_arguments(self.SCHEMA, "not-a-dict").valid)

    def test_strip_null_optionals(self) -> None:
        rejected = validate_tool_arguments(self.SCHEMA, {"email": "a@b.com", "note": None, "limit": None})
        self.assertFalse(rejected.valid)

        stripped = validate_tool_arguments(
            self.SCHEMA,
            {
                "email": "a@b.com",
                "note": None,
                "limit": None,
                "nested": {"req": "ok", "opt": None},
            },
            strip_null_optionals=True,
        )
        self.assertTrue(stripped.valid)
        self.assertEqual(stripped.value, {"email": "a@b.com", "nested": {"req": "ok"}})

        # Required null must still fail
        req_null = validate_tool_arguments(self.SCHEMA, {"email": None}, strip_null_optionals=True)
        self.assertFalse(req_null.valid)
        nested_req_null = validate_tool_arguments(
            self.SCHEMA,
            {"email": "a@b.com", "nested": {"req": None}},
            strip_null_optionals=True,
        )
        self.assertFalse(nested_req_null.valid)


class TestLockInboxEnforcement(unittest.TestCase):
    def test_required_inbox_tools_locked(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(
            client=client,
            preset="full",
            default_inbox_id="inb_locked",
            lock_inbox=True,
        )

        ok = tk.execute("list_threads", {"limit": 10})
        self.assertTrue(ok.ok)
        client.threads.list.assert_called_once_with("inb_locked", limit=10)

        blocked = tk.execute("list_threads", {"inboxId": "inb_other"})
        self.assertFalse(blocked.ok)
        assert blocked.error is not None
        self.assertEqual(blocked.error.code, "inbox_scope_violation")
        self.assertEqual(client.threads.list.call_count, 1)

    def test_optional_inbox_tools_pinned_and_override_rejected(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(
            client=client,
            preset="full",
            default_inbox_id="inb_locked",
            lock_inbox=True,
        )

        self.assertTrue(tk.execute("list_smart_labels", {}).ok)
        client.smart_labels.list.assert_called_once_with(inbox_id="inb_locked")

        self.assertTrue(tk.execute("preview_smart_label", {"prompt": "Invoices"}).ok)
        client.smart_labels.preview.assert_called_once_with(prompt="Invoices", inbox_id="inb_locked")

        self.assertTrue(tk.execute("get_deliverability_summary", {"range": "7d"}).ok)
        client.deliverability.summary.assert_called_once_with(range="7d", inbox_id="inb_locked")

        self.assertTrue(tk.execute("resolve_peer", {"email": "peer@example.com"}).ok)
        client.peers.resolve.assert_called_once_with(email="peer@example.com", inbox_id="inb_locked")

        for tool_name, args in (
            ("list_smart_labels", {"inboxId": "inb_other"}),
            ("preview_smart_label", {"prompt": "Invoices", "inboxId": "inb_other"}),
            ("get_deliverability_summary", {"inboxId": "inb_other"}),
            ("resolve_peer", {"email": "peer@example.com", "inboxId": "inb_other"}),
        ):
            res = tk.execute(tool_name, args)
            self.assertFalse(res.ok, tool_name)
            assert res.error is not None
            self.assertEqual(res.error.code, "inbox_scope_violation", tool_name)

    def test_thread_only_mutations_verify_ownership_sync_and_async(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(
            client=client,
            preset="full",
            default_inbox_id="inb_locked",
            lock_inbox=True,
        )

        # Owned thread passes
        label_ok = tk.execute("update_thread_labels", {"threadId": "thr_owned", "add": ["vip"]})
        self.assertTrue(label_ok.ok)
        client.threads.get.assert_called_with("inb_locked", "thr_owned")
        client.labels.update_thread.assert_called_once_with("thr_owned", add=["vip"])

        link_ok = tk.execute(
            "link_thread_to_a2a_context",
            {"emailThreadId": "thr_owned", "a2aContextId": "ctx_1"},
        )
        self.assertTrue(link_ok.ok)
        client.conversation_links.create.assert_called_once_with(
            email_thread_id="thr_owned",
            a2a_context_id="ctx_1",
        )

        # Foreign thread (threads.get raises) blocked
        client.threads.get.side_effect = RuntimeError("404 not found")
        blocked_err = tk.execute("update_thread_labels", {"threadId": "thr_foreign", "add": ["vip"]})
        self.assertFalse(blocked_err.ok)
        assert blocked_err.error is not None
        self.assertEqual(blocked_err.error.code, "inbox_scope_violation")
        self.assertEqual(client.labels.update_thread.call_count, 1)

        # Foreign thread (returned thread has mismatched inbox_id via object attr) blocked
        client.threads.get.side_effect = lambda _inb, tid: SimpleNamespace(
            thread=SimpleNamespace(id=tid, inbox_id="inb_other"),
            messages=[],
        )
        blocked_mismatch = tk.execute(
            "link_thread_to_a2a_context",
            {"emailThreadId": "thr_foreign_2", "a2aContextId": "ctx_2"},
        )
        self.assertFalse(blocked_mismatch.ok)
        assert blocked_mismatch.error is not None
        self.assertEqual(blocked_mismatch.error.code, "inbox_scope_violation")
        self.assertEqual(client.conversation_links.create.call_count, 1)

        # Async ownership verification
        async_client = make_async_mock_client()
        async_client.threads.get.side_effect = RuntimeError("404")
        async_tk = AgentMailerToolkit(
            async_client=async_client,
            preset="full",
            default_inbox_id="inb_locked",
            lock_inbox=True,
        )
        res = asyncio.run(
            async_tk.aexecute("update_thread_labels", {"threadId": "thr_foreign", "add": ["x"]})
        )
        self.assertFalse(res.ok)
        assert res.error is not None
        self.assertEqual(res.error.code, "inbox_scope_violation")
        async_client.labels.update_thread.assert_not_awaited()


class TestA2ASafetyAndCrossFieldValidation(unittest.TestCase):
    def test_send_a2a_message_locked_to_send_message(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(client=client, preset="a2a", caller_handle="sender-bot")

        rejected = tk.execute(
            "send_a2a_message",
            {"handle": "peer-bot", "text": "hi", "method": "CancelTask", "params": {"id": "tsk_1"}},
        )
        self.assertFalse(rejected.ok)
        assert rejected.error is not None
        self.assertEqual(rejected.error.code, "invalid_arguments")

        ok = tk.execute(
            "send_a2a_message",
            {"handle": "peer-bot", "text": "Please review PR #42", "historyLength": 5},
        )
        self.assertTrue(ok.ok)
        client.a2a.send_task.assert_called_once()
        pos_args, kwargs = client.a2a.send_task.call_args
        self.assertEqual(pos_args, ("peer-bot",))
        self.assertEqual(kwargs["a2a_version"], "1.0")
        self.assertEqual(kwargs["jsonrpc"], "2.0")
        self.assertEqual(kwargs["method"], "SendMessage")
        self.assertEqual(kwargs["agent_mailer_identity"], "sender-bot")
        self.assertRegex(kwargs["id"], UUID_V4_RE)
        msg = kwargs["params"]["message"]
        self.assertEqual(msg["role"], "ROLE_USER")
        self.assertRegex(msg["messageId"], UUID_V4_RE)
        self.assertEqual(msg["parts"], [{"text": "Please review PR #42"}])
        self.assertEqual(kwargs["params"]["configuration"], {"historyLength": 5})

    def test_step2_cross_field_validation_runs_before_approval_hook(self) -> None:
        client = make_sync_mock_client()
        hook = MagicMock(return_value=ApprovalDecision(approved=True))
        tk = AgentMailerToolkit(
            client=client,
            preset="full",
            default_inbox_id="inb_1",
            on_before_external_write=hook,
        )

        # send_a2a_message without text or parts
        r1 = tk.execute("send_a2a_message", {"handle": "peer-bot"})
        self.assertFalse(r1.ok)
        assert r1.error is not None
        self.assertEqual(r1.error.code, "invalid_arguments")

        # call_external_a2a_agent without text or parts
        r2 = tk.execute(
            "call_external_a2a_agent",
            {"targetCardUrl": "https://agent.example.com/.well-known/agent-card.json"},
        )
        self.assertFalse(r2.ok)
        assert r2.error is not None
        self.assertEqual(r2.error.code, "invalid_arguments")

        # call_external_a2a_agent with invalid URL scheme
        r3 = tk.execute(
            "call_external_a2a_agent",
            {"targetCardUrl": "ftp://bad.example.com/card.json", "text": "hi"},
        )
        self.assertFalse(r3.ok)
        assert r3.error is not None
        self.assertEqual(r3.error.code, "invalid_arguments")

        # create_a2a_push_config with invalid URL
        r4 = tk.execute(
            "create_a2a_push_config",
            {"taskId": "tsk_1", "url": "javascript:alert(1)"},
        )
        self.assertFalse(r4.ok)
        assert r4.error is not None
        self.assertEqual(r4.error.code, "invalid_arguments")

        # create_a2a_push_config with authCredentials without authSchemes
        r5 = tk.execute(
            "create_a2a_push_config",
            {"taskId": "tsk_1", "url": "https://hooks.example.com/cb", "authCredentials": "tok"},
        )
        self.assertFalse(r5.ok)
        assert r5.error is not None
        self.assertEqual(r5.error.code, "invalid_arguments")

        # update_a2a_task with role/messageId but no text or parts
        r6 = tk.execute(
            "update_a2a_task",
            {"taskId": "tsk_1", "state": "TASK_STATE_WORKING", "role": "ROLE_AGENT"},
        )
        self.assertFalse(r6.ok)
        assert r6.error is not None
        self.assertEqual(r6.error.code, "invalid_arguments")

        # invalid ISO 8601 timestamp rejected in Step 2
        r7 = tk.execute("list_threads", {"before": "not-a-timestamp"})
        self.assertFalse(r7.ok)
        assert r7.error is not None
        self.assertEqual(r7.error.code, "invalid_arguments")

        # Approval hook must NEVER have been called for any invalid payload!
        hook.assert_not_called()


class TestAutoUuidAndRedaction(unittest.TestCase):
    def test_auto_uuid_idempotency_and_message_id_preserves_caller_values(self) -> None:
        client = make_sync_mock_client()
        tk = AgentMailerToolkit(client=client, preset="full", default_inbox_id="inb_1")

        tk.execute("send_email", {"to": ["a@example.com"], "text": "hi"})
        self.assertRegex(client.messages.send.call_args.kwargs["idempotency_key"], UUID_V4_RE)

        tk.execute(
            "send_email",
            {"to": ["a@example.com"], "text": "hi", "idempotencyKey": "custom-idem-1"},
        )
        self.assertEqual(client.messages.send.call_args.kwargs["idempotency_key"], "custom-idem-1")

        tk.execute("reply_to_message", {"messageId": "msg_1", "text": "reply"})
        self.assertRegex(client.messages.reply.call_args.kwargs["idempotency_key"], UUID_V4_RE)

        tk.execute("forward_message", {"messageId": "msg_1", "to": ["b@example.com"]})
        self.assertRegex(client.messages.forward.call_args.kwargs["idempotency_key"], UUID_V4_RE)

        tk.execute("send_draft", {"draftId": "drf_1"})
        self.assertRegex(client.drafts.send.call_args.kwargs["idempotency_key"], UUID_V4_RE)

        tk.execute("send_a2a_message", {"handle": "peer", "text": "hi", "messageId": "caller-m1"})
        self.assertEqual(
            client.a2a.send_task.call_args.kwargs["params"]["message"]["messageId"],
            "caller-m1",
        )

        tk.execute(
            "call_external_a2a_agent",
            {"targetCardUrl": "https://agent.example.com/.well-known/agent-card.json", "text": "ping"},
        )
        self.assertRegex(client.a2a.call_external.call_args.kwargs["message"]["message_id"], UUID_V4_RE)

        tk.execute(
            "update_a2a_task",
            {"taskId": "tsk_1", "state": "TASK_STATE_COMPLETED", "text": "done"},
        )
        self.assertRegex(client.a2a.update_task.call_args.kwargs["message"]["message_id"], UUID_V4_RE)

    def test_redact_secrets_and_sdk_error_sanitization(self) -> None:
        fake_am = "am_" + "live_" + "9" * 24
        fake_sk_dash = "sk-" + "test_" + "a" * 24
        fake_sk_under = "sk_" + "live_" + "b" * 24
        fake_whsec = "whsec_" + "sig_" + "c" * 24
        fake_bearer = "tok_" + "d" * 36
        fake_basic = "dXNlcjpwYXNz"
        fake_custom = "custom_raw_api_key_value_999"

        raw = (
            f"headers: {{'authorization': 'Bearer {fake_bearer}', 'x-api-key': '{fake_custom}'}} "
            f"Basic {fake_basic} Token my_tok_value_12345 "
            f"am={fake_am} sk1={fake_sk_dash} sk2={fake_sk_under} wh={fake_whsec}"
        )
        redacted = redact_secrets(raw, [fake_custom])
        for secret in (
            fake_am,
            fake_sk_dash,
            fake_sk_under,
            fake_whsec,
            fake_bearer,
            fake_basic,
            fake_custom,
            "my_tok_value_12345",
        ):
            self.assertNotIn(secret, redacted)

        # Also verify SDK error normalization redacts configured api_key & captures status_code
        class FakeApiError(Exception):
            def __init__(self, status_code: int, message: str) -> None:
                super().__init__(message)
                self.status_code = status_code

        client = make_sync_mock_client()
        client.inboxes.list.side_effect = FakeApiError(
            401,
            f"Unauthorized with Authorization: Bearer {fake_bearer} and key {fake_custom}",
        )
        tk = AgentMailerToolkit(client=client, api_key=fake_custom)
        res = tk.execute("list_inboxes", {})
        self.assertFalse(res.ok)
        assert res.error is not None
        self.assertEqual(res.error.code, "sdk_error")
        self.assertEqual(res.error.status_code, 401)
        self.assertNotIn(fake_bearer, res.error.message)
        self.assertNotIn(fake_custom, res.error.message)

        # Verify per-call remoteAuthorization credential is redacted if echoed in SDK errors
        opaque_remote_secret = "opaque_remote_cred_xyz_789"
        client2 = make_sync_mock_client()
        client2.a2a.call_external.side_effect = RuntimeError(
            f"Remote server rejected credential {opaque_remote_secret}"
        )
        tk2 = AgentMailerToolkit(client=client2, preset="a2a")
        res2 = tk2.execute(
            "call_external_a2a_agent",
            {
                "targetCardUrl": "https://remote.example.com/.well-known/agent-card.json",
                "text": "hello",
                "remoteAuthorization": opaque_remote_secret,
            },
        )
        self.assertFalse(res2.ok)
        assert res2.error is not None
        self.assertNotIn(opaque_remote_secret, res2.error.message)


class TestSyncAndAsyncExecutionAndHooks(unittest.TestCase):
    def test_sync_execute_rejects_async_approval_hook_without_treating_coroutine_as_truthy(self) -> None:
        client = make_sync_mock_client()

        async def async_deny(_req: ExternalWriteApprovalRequest) -> ApprovalDecision:
            return ApprovalDecision(approved=False, reason="never")

        tk = AgentMailerToolkit(
            client=client,
            preset="email",
            default_inbox_id="inb_1",
            on_before_external_write=async_deny,
        )
        res = tk.execute("send_email", {"to": ["user@example.com"], "text": "Hi"})
        self.assertFalse(res.ok)
        assert res.error is not None
        self.assertEqual(res.error.code, "approval_denied")
        self.assertIn("aexecute", res.error.message)
        client.messages.send.assert_not_called()

        # Also test a non-coroutine function that returns a coroutine object (must close it cleanly!)
        def sneaky_wrapper(req: ExternalWriteApprovalRequest) -> Any:
            return async_deny(req)

        tk2 = AgentMailerToolkit(
            client=client,
            preset="email",
            default_inbox_id="inb_1",
            on_before_external_write=sneaky_wrapper,
        )
        with warnings.catch_warnings(record=True) as caught:
            warnings.simplefilter("always")
            res2 = tk2.execute("send_email", {"to": ["user@example.com"], "text": "Hi"})
        self.assertFalse(res2.ok)
        assert res2.error is not None
        self.assertEqual(res2.error.code, "approval_denied")
        self.assertIn("aexecute", res2.error.message)
        client.messages.send.assert_not_called()
        runtime_warnings = [w for w in caught if issubclass(w.category, RuntimeWarning)]
        self.assertEqual(runtime_warnings, [])

    def test_sync_approval_hook_allow_and_deny(self) -> None:
        client = make_sync_mock_client()
        seen: list[ExternalWriteApprovalRequest] = []
        allow = False

        def hook(req: ExternalWriteApprovalRequest) -> ApprovalDecision:
            seen.append(req)
            return ApprovalDecision(approved=True) if allow else ApprovalDecision(approved=False, reason="Needs review")

        tk = AgentMailerToolkit(
            client=client,
            preset="full",
            default_inbox_id="inb_1",
            on_before_external_write=hook,
        )

        # Read and private_write skip hook
        self.assertTrue(tk.execute("list_inboxes", {}).ok)
        self.assertTrue(tk.execute("create_draft", {"to": ["x@example.com"], "subject": "D"}).ok)
        self.assertEqual(len(seen), 0)

        # External write denied
        denied = tk.execute("send_email", {"to": ["x@example.com"], "text": "Hi"})
        self.assertFalse(denied.ok)
        assert denied.error is not None
        self.assertEqual(denied.error.code, "approval_denied")
        self.assertIn("Needs review", denied.error.message)
        self.assertEqual(len(seen), 1)
        self.assertEqual(seen[0].tool_name, "send_email")
        self.assertEqual(seen[0].safety_tier, "external_write")
        self.assertEqual(seen[0].arguments["inboxId"], "inb_1")
        client.messages.send.assert_not_called()

        # External write approved
        allow = True
        approved = tk.execute("send_email", {"to": ["x@example.com"], "text": "Hi"})
        self.assertTrue(approved.ok)
        client.messages.send.assert_called_once()

    def test_aexecute_uses_async_client_or_falls_back_to_sync_client_and_awaits_hooks(self) -> None:
        # 1. Native async_client + async approval hook
        async_client = make_async_mock_client()
        seen_async: list[str] = []

        async def async_approve(req: ExternalWriteApprovalRequest) -> ApprovalDecision:
            await asyncio.sleep(0)
            seen_async.append(req.tool_name)
            return ApprovalDecision(approved=True)

        tk_async = AgentMailerToolkit(
            async_client=async_client,
            preset="email",
            default_inbox_id="inb_1",
            on_before_external_write=async_approve,
        )
        res = asyncio.run(tk_async.aexecute("send_email", {"to": ["a@example.com"], "text": "hi"}))
        self.assertTrue(res.ok)
        self.assertEqual(seen_async, ["send_email"])
        async_client.messages.send.assert_awaited_once()

        # 2. Sync client fallback via asyncio.to_thread + sync approval hook
        sync_client = make_sync_mock_client()
        sync_hook = MagicMock(return_value=ApprovalDecision(approved=True))
        tk_sync_only = AgentMailerToolkit(
            client=sync_client,
            preset="email",
            default_inbox_id="inb_1",
            on_before_external_write=sync_hook,
        )
        res2 = asyncio.run(tk_sync_only.aexecute("send_email", {"to": ["b@example.com"], "text": "hi"}))
        self.assertTrue(res2.ok)
        sync_hook.assert_called_once()
        sync_client.messages.send.assert_called_once()

        # 3. Sync execute() on async-only toolkit returns structured sdk_error directing to aexecute
        sync_on_async_only = tk_async.execute("list_inboxes", {})
        self.assertFalse(sync_on_async_only.ok)
        assert sync_on_async_only.error is not None
        self.assertEqual(sync_on_async_only.error.code, "sdk_error")
        self.assertIn("aexecute", sync_on_async_only.error.message)


class TestAll28HandlersSyncAndAsync(unittest.TestCase):
    def _run_all_28(self, *, use_async: bool) -> None:
        client = make_async_mock_client() if use_async else make_sync_mock_client()
        tk = AgentMailerToolkit(
            client=None if use_async else client,
            async_client=client if use_async else None,
            preset="full",
            default_inbox_id="inb_1",
            default_pod_id="pod_1",
            caller_handle="my-agent",
        )

        def invoke(tool_name: str, args: dict[str, Any]) -> Any:
            if use_async:
                return asyncio.run(tk.aexecute(tool_name, args))
            return tk.execute(tool_name, args)

        # 1. list_inboxes
        self.assertTrue(invoke("list_inboxes", {"limit": 25, "pageToken": "pg_1"}).ok)
        client.inboxes.list.assert_called_once_with(limit=25, page_token="pg_1")

        # 2. list_threads (with ISO datetimes converted to dt.datetime)
        self.assertTrue(
            invoke(
                "list_threads",
                {
                    "limit": 10,
                    "pageToken": "pg_2",
                    "label": "support",
                    "query": "invoice",
                    "before": "2026-12-01T00:00:00Z",
                    "after": "2026-01-01T00:00:00Z",
                    "direction": "inbound",
                    "unreadOnly": True,
                    "starredOnly": False,
                    "includeArchived": True,
                },
            ).ok
        )
        client.threads.list.assert_called_once_with(
            "inb_1",
            limit=10,
            page_token="pg_2",
            label="support",
            query="invoice",
            before=dt.datetime(2026, 12, 1, 0, 0, tzinfo=dt.timezone.utc),
            after=dt.datetime(2026, 1, 1, 0, 0, tzinfo=dt.timezone.utc),
            direction="inbound",
            unread_only=True,
            starred_only=False,
            include_archived=True,
        )

        # 3. get_thread
        self.assertTrue(invoke("get_thread", {"threadId": "thr_1"}).ok)
        client.threads.get.assert_called_once_with("inb_1", "thr_1")

        # 4. list_messages
        self.assertTrue(
            invoke(
                "list_messages",
                {
                    "limit": 5,
                    "pageToken": "pg_3",
                    "threadId": "thr_1",
                    "unreadOnly": True,
                    "starredOnly": True,
                    "includeArchived": False,
                },
            ).ok
        )
        client.messages.list.assert_called_once_with(
            "inb_1",
            limit=5,
            page_token="pg_3",
            thread_id="thr_1",
            unread_only=True,
            starred_only=True,
            include_archived=False,
        )

        # 5. get_message
        self.assertTrue(invoke("get_message", {"messageId": "msg_1"}).ok)
        client.messages.get.assert_called_once_with("inb_1", "msg_1")

        # 6. list_smart_labels
        self.assertTrue(invoke("list_smart_labels", {"enabled": True}).ok)
        client.smart_labels.list.assert_called_once_with(pod_id="pod_1", enabled=True)

        # 7. get_deliverability_summary
        self.assertTrue(invoke("get_deliverability_summary", {"range": "30d"}).ok)
        client.deliverability.summary.assert_called_once_with(pod_id="pod_1", range="30d")

        # 8. list_suppressions
        self.assertTrue(
            invoke(
                "list_suppressions",
                {"reason": "hard_bounce", "query": "bad@", "limit": 20, "cursor": "cur_1"},
            ).ok
        )
        client.suppressions.list.assert_called_once_with(
            reason="hard_bounce",
            query="bad@",
            limit=20,
            cursor="cur_1",
        )

        # 9. lookup_contacts
        self.assertTrue(invoke("lookup_contacts", {"emailDomain": "example.com"}).ok)
        client.contacts.lookup.assert_called_once_with(
            email_domain="example.com",
            agent_mailer_identity="my-agent",
        )

        # 10. resolve_peer
        self.assertTrue(invoke("resolve_peer", {"handle": "peer-1"}).ok)
        client.peers.resolve.assert_called_once_with(
            handle="peer-1",
            agent_mailer_identity="my-agent",
        )

        # 11. get_a2a_agent_card
        self.assertTrue(invoke("get_a2a_agent_card", {"handle": "peer-1"}).ok)
        client.a2a.get_agent_card.assert_called_once_with(
            "peer-1",
            agent_mailer_identity="my-agent",
        )

        # 12. list_a2a_tasks
        self.assertTrue(
            invoke(
                "list_a2a_tasks",
                {
                    "direction": "outbound",
                    "state": "TASK_STATE_WORKING",
                    "limit": 15,
                    "pageToken": "pt_1",
                },
            ).ok
        )
        client.a2a.list_tasks.assert_called_once_with(
            direction="outbound",
            state="TASK_STATE_WORKING",
            limit=15,
            page_token="pt_1",
            agent_mailer_identity="my-agent",
        )

        # 13. get_a2a_task
        self.assertTrue(invoke("get_a2a_task", {"taskId": "tsk_1", "historyLength": 3}).ok)
        client.a2a.get_task.assert_called_once_with(
            "tsk_1",
            history_length=3,
            agent_mailer_identity="my-agent",
        )

        # 14. create_draft
        self.assertTrue(
            invoke(
                "create_draft",
                {
                    "to": ["user@example.com"],
                    "subject": "Hello",
                    "text": "Body",
                    "sendAt": "2026-12-25T09:00:00Z",
                },
            ).ok
        )
        client.drafts.create.assert_called_once_with(
            "inb_1",
            to=["user@example.com"],
            subject="Hello",
            text="Body",
            send_at=dt.datetime(2026, 12, 25, 9, 0, tzinfo=dt.timezone.utc),
        )

        # 15. update_draft
        self.assertTrue(
            invoke(
                "update_draft",
                {"draftId": "drf_1", "subject": "Updated", "expectedVersion": 1},
            ).ok
        )
        client.drafts.update.assert_called_once_with(
            "inb_1",
            "drf_1",
            subject="Updated",
            expected_version=1,
        )

        # 16. update_thread_state
        self.assertTrue(
            invoke(
                "update_thread_state",
                {"threadId": "thr_1", "isRead": True, "isStarred": True, "archived": False},
            ).ok
        )
        client.threads.update_state.assert_called_once_with(
            "inb_1",
            "thr_1",
            is_read=True,
            is_starred=True,
            archived=False,
        )

        # 17. update_thread_labels
        self.assertTrue(
            invoke(
                "update_thread_labels",
                {"threadId": "thr_1", "add": ["billing"], "remove": ["triage"]},
            ).ok
        )
        client.labels.update_thread.assert_called_once_with(
            "thr_1",
            add=["billing"],
            remove=["triage"],
        )

        # 18. send_email
        self.assertTrue(
            invoke(
                "send_email",
                {
                    "to": ["user@example.com"],
                    "subject": "Hi",
                    "text": "Body",
                    "includeSignature": True,
                    "idempotencyKey": "idem_send",
                },
            ).ok
        )
        client.messages.send.assert_called_once_with(
            "inb_1",
            idempotency_key="idem_send",
            to=["user@example.com"],
            subject="Hi",
            text="Body",
            include_signature=True,
        )

        # 19. reply_to_message
        self.assertTrue(
            invoke(
                "reply_to_message",
                {"messageId": "msg_1", "text": "Thanks", "idempotencyKey": "idem_reply"},
            ).ok
        )
        client.messages.reply.assert_called_once_with(
            "inb_1",
            "msg_1",
            idempotency_key="idem_reply",
            text="Thanks",
        )

        # 20. forward_message
        self.assertTrue(
            invoke(
                "forward_message",
                {
                    "messageId": "msg_1",
                    "to": ["other@example.com"],
                    "text": "FYI",
                    "idempotencyKey": "idem_fwd",
                },
            ).ok
        )
        client.messages.forward.assert_called_once_with(
            "inb_1",
            "msg_1",
            idempotency_key="idem_fwd",
            to=["other@example.com"],
            text="FYI",
        )

        # 21. send_draft
        self.assertTrue(
            invoke(
                "send_draft",
                {"draftId": "drf_1", "expectedVersion": 2, "idempotencyKey": "idem_draft"},
            ).ok
        )
        client.drafts.send.assert_called_once_with(
            "inb_1",
            "drf_1",
            idempotency_key="idem_draft",
            expected_version=2,
        )

        # 22. preview_smart_label
        self.assertTrue(
            invoke(
                "preview_smart_label",
                {"prompt": "Flag billing inquiries", "minConfidence": 0.8, "limit": 10},
            ).ok
        )
        client.smart_labels.preview.assert_called_once_with(
            prompt="Flag billing inquiries",
            min_confidence=0.8,
            pod_id="pod_1",
            limit=10,
        )

        # 23. create_suppression
        self.assertTrue(
            invoke(
                "create_suppression",
                {"email": "bounce@example.com", "reason": "manual", "note": "Opted out"},
            ).ok
        )
        client.suppressions.create.assert_called_once_with(
            email="bounce@example.com",
            reason="manual",
            note="Opted out",
        )

        # 24. send_a2a_message
        self.assertTrue(
            invoke(
                "send_a2a_message",
                {
                    "handle": "peer-1",
                    "text": "Run audit",
                    "messageId": "m_24",
                    "contextId": "ctx_24",
                },
            ).ok
        )
        pos_args, kw = client.a2a.send_task.call_args
        self.assertEqual(pos_args, ("peer-1",))
        self.assertEqual(kw["a2a_version"], "1.0")
        self.assertEqual(kw["jsonrpc"], "2.0")
        self.assertEqual(kw["method"], "SendMessage")
        self.assertEqual(kw["agent_mailer_identity"], "my-agent")
        self.assertEqual(
            kw["params"],
            {
                "message": {
                    "messageId": "m_24",
                    "role": "ROLE_USER",
                    "parts": [{"text": "Run audit"}],
                    "contextId": "ctx_24",
                }
            },
        )

        # 25. update_a2a_task
        self.assertTrue(
            invoke(
                "update_a2a_task",
                {
                    "taskId": "tsk_1",
                    "state": "TASK_STATE_COMPLETED",
                    "text": "All done",
                    "messageId": "m_25",
                    "artifacts": [
                        {
                            "artifactId": "art_1",
                            "parts": [{"text": "report", "mediaType": "text/plain"}],
                        }
                    ],
                },
            ).ok
        )
        client.a2a.update_task.assert_called_once_with(
            "tsk_1",
            state="TASK_STATE_COMPLETED",
            agent_mailer_identity="my-agent",
            message={
                "message_id": "m_25",
                "role": "ROLE_AGENT",
                "parts": [{"text": "All done"}],
            },
            artifacts=[
                {
                    "artifact_id": "art_1",
                    "parts": [{"text": "report", "media_type": "text/plain"}],
                }
            ],
        )

        # 26. call_external_a2a_agent
        self.assertTrue(
            invoke(
                "call_external_a2a_agent",
                {
                    "targetCardUrl": "https://remote.example.com/.well-known/agent-card.json",
                    "text": "Summarize",
                    "messageId": "m_26",
                    "contextId": "ctx_26",
                },
            ).ok
        )
        client.a2a.call_external.assert_called_once_with(
            target_card_url="https://remote.example.com/.well-known/agent-card.json",
            agent_mailer_identity="my-agent",
            context_id="ctx_26",
            message={
                "message_id": "m_26",
                "role": "ROLE_USER",
                "parts": [{"text": "Summarize"}],
                "context_id": "ctx_26",
            },
        )

        # 27. create_a2a_push_config
        self.assertTrue(
            invoke(
                "create_a2a_push_config",
                {
                    "taskId": "tsk_1",
                    "url": "https://hooks.example.com/a2a",
                    "token": "verify-tok",
                    "authSchemes": ["Bearer"],
                    "authCredentials": "cb-cred",
                },
            ).ok
        )
        client.a2a.create_push_config.assert_called_once_with(
            "tsk_1",
            url="https://hooks.example.com/a2a",
            token="verify-tok",
            authentication={"schemes": ["Bearer"], "credentials": "cb-cred"},
            agent_mailer_identity="my-agent",
        )

        # 28. link_thread_to_a2a_context
        self.assertTrue(
            invoke(
                "link_thread_to_a2a_context",
                {
                    "emailThreadId": "thr_1",
                    "a2aContextId": "ctx_1",
                    "note": "Escalated via A2A",
                },
            ).ok
        )
        client.conversation_links.create.assert_called_once_with(
            email_thread_id="thr_1",
            a2a_context_id="ctx_1",
            note="Escalated via A2A",
            agent_mailer_identity="my-agent",
        )

    def test_all_28_handlers_sync(self) -> None:
        self._run_all_28(use_async=False)

    def test_all_28_handlers_async(self) -> None:
        self._run_all_28(use_async=True)


if __name__ == "__main__":
    unittest.main()
