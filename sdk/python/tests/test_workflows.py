from types import SimpleNamespace
import unittest
from unittest.mock import Mock

from agentmailer.workflows import (
    AgentMailerWorkflows,
    EnsureInboxRequest,
    LookupContactsRequest,
    ResolvePeerRequest,
)


class AgentMailerWorkflowsTest(unittest.TestCase):
    def test_ensure_inbox_reuses_an_existing_identity(self) -> None:
        inbox = SimpleNamespace(
            address="triage@agentmailer.ai",
            client_id="customer-42",
            pod_id="pod_test",
        )
        client = SimpleNamespace(
            inboxes=SimpleNamespace(
                list=Mock(
                    return_value=SimpleNamespace(inboxes=[inbox], next_page_token=None)
                ),
                create=Mock(),
            )
        )

        result = AgentMailerWorkflows(client).ensure_inbox(
            EnsureInboxRequest(username="triage", client_id="customer-42")
        )

        self.assertIs(result, inbox)
        client.inboxes.create.assert_not_called()

    def test_list_all_inboxes_follows_pagination(self) -> None:
        first = SimpleNamespace(address="first@agentmailer.ai")
        second = SimpleNamespace(address="second@agentmailer.ai")
        list_method = Mock(
            side_effect=[
                SimpleNamespace(inboxes=[first], next_page_token="next"),
                SimpleNamespace(inboxes=[second], next_page_token=None),
            ]
        )
        client = SimpleNamespace(inboxes=SimpleNamespace(list=list_method))

        self.assertEqual(AgentMailerWorkflows(client).list_all_inboxes(), [first, second])
        self.assertEqual(list_method.call_args_list[1].kwargs["page_token"], "next")

    def test_send_text_preserves_the_caller_idempotency_key(self) -> None:
        message = SimpleNamespace(id="msg_sent")
        send = Mock(return_value=SimpleNamespace(message=message))
        client = SimpleNamespace(messages=SimpleNamespace(send=send))

        result = AgentMailerWorkflows(client).send_text(
            inbox_id="inb_sender",
            idempotency_key="send-welcome-42",
            to="recipient@example.com",
            subject="Welcome",
            text="Hello",
        )

        self.assertIs(result, message)
        send.assert_called_once_with(
            "inb_sender",
            idempotency_key="send-welcome-42",
            to=["recipient@example.com"],
            subject="Welcome",
            text="Hello",
        )

    def test_resolve_peer_forwards_query_and_identity(self) -> None:
        resolution = SimpleNamespace(preferred_channel="a2a")
        resolve = Mock(return_value=resolution)
        client = SimpleNamespace(peers=SimpleNamespace(resolve=resolve))

        result = AgentMailerWorkflows(client).resolve_peer(
            ResolvePeerRequest(
                handle="partner-bot",
                inbox_id="inb_sender",
                agent_mailer_identity="my-bot",
            )
        )

        self.assertIs(result, resolution)
        resolve.assert_called_once_with(
            email=None,
            handle="partner-bot",
            contact_id=None,
            inbox_id="inb_sender",
            agent_mailer_identity="my-bot",
        )

    def test_lookup_contacts_returns_contact_list(self) -> None:
        contact = SimpleNamespace(id="cnt_123")
        lookup = Mock(return_value=SimpleNamespace(contacts=[contact]))
        client = SimpleNamespace(contacts=SimpleNamespace(lookup=lookup))

        result = AgentMailerWorkflows(client).lookup_contacts(
            LookupContactsRequest(
                email_domain="example.com",
                agent_mailer_identity="my-bot",
            )
        )

        self.assertEqual(result, [contact])
        lookup.assert_called_once_with(
            email=None,
            email_contains=None,
            email_domain="example.com",
            a2a_handle=None,
            a2a_card_url=None,
            agent_mailer_identity="my-bot",
        )


if __name__ == "__main__":
    unittest.main()
