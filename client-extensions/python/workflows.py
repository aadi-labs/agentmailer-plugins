from __future__ import annotations

from dataclasses import dataclass
from typing import TYPE_CHECKING, Iterable, Optional

if TYPE_CHECKING:
    from .client import AgentMailer
    from .types import A2AAgentCard, Contact, Inbox, Message, PeerResolution


@dataclass(frozen=True)
class EnsureInboxRequest:
    username: str
    pod_id: Optional[str] = None
    domain_id: Optional[str] = None
    client_id: Optional[str] = None
    display_name: Optional[str] = None


@dataclass(frozen=True)
class ResolvePeerRequest:
    email: Optional[str] = None
    handle: Optional[str] = None
    contact_id: Optional[str] = None
    inbox_id: Optional[str] = None
    agent_mailer_identity: Optional[str] = None


@dataclass(frozen=True)
class LookupContactsRequest:
    email: Optional[str] = None
    email_contains: Optional[str] = None
    email_domain: Optional[str] = None
    a2a_handle: Optional[str] = None
    a2a_card_url: Optional[str] = None
    agent_mailer_identity: Optional[str] = None


class AgentMailerWorkflows:
    """Read-first, retry-safe workflows over the generated endpoint clients."""

    def __init__(self, client: AgentMailer):
        self.client = client

    def list_all_inboxes(self) -> list[Inbox]:
        inboxes: list[Inbox] = []
        page_token: Optional[str] = None
        while True:
            page = self.client.inboxes.list(limit=100, page_token=page_token)
            inboxes.extend(page.inboxes)
            page_token = page.next_page_token
            if not page_token:
                return inboxes

    def ensure_inbox(self, request: EnsureInboxRequest) -> Inbox:
        expected_local_part = request.username.lower()
        for inbox in self.list_all_inboxes():
            local_part = inbox.address.split("@", 1)[0].lower()
            same_client = bool(request.client_id and inbox.client_id == request.client_id)
            same_address = local_part == expected_local_part and (
                not request.pod_id or inbox.pod_id == request.pod_id
            )
            if same_client or same_address:
                return inbox

        return self.client.inboxes.create(
            username=request.username,
            pod_id=request.pod_id,
            domain_id=request.domain_id,
            client_id=request.client_id,
            display_name=request.display_name,
        ).inbox

    def send_text(
        self,
        *,
        inbox_id: str,
        idempotency_key: str,
        to: str | Iterable[str],
        subject: str,
        text: str,
    ) -> Message:
        recipients = [to] if isinstance(to, str) else list(to)
        return self.client.messages.send(
            inbox_id,
            idempotency_key=idempotency_key,
            to=recipients,
            subject=subject,
            text=text,
        ).message

    def discover_agent(self, handle: str) -> A2AAgentCard:
        return self.client.a2a.get_agent_card(handle)

    def resolve_peer(self, request: ResolvePeerRequest) -> PeerResolution:
        return self.client.peers.resolve(
            email=request.email,
            handle=request.handle,
            contact_id=request.contact_id,
            inbox_id=request.inbox_id,
            agent_mailer_identity=request.agent_mailer_identity,
        )

    def lookup_contacts(self, request: LookupContactsRequest) -> list[Contact]:
        return list(
            self.client.contacts.lookup(
                email=request.email,
                email_contains=request.email_contains,
                email_domain=request.email_domain,
                a2a_handle=request.a2a_handle,
                a2a_card_url=request.a2a_card_url,
                agent_mailer_identity=request.agent_mailer_identity,
            ).contacts
        )
