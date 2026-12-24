from __future__ import annotations

import datetime as dt
from typing import Any, Callable, Mapping
from uuid import uuid4

from .types import SdkCallSpec


class InvalidHandlerArgumentsError(ValueError):
    def __init__(self, path: str, message: str) -> None:
        super().__init__(message)
        self.path = path
        self.message = message


def compact_kwargs(**kwargs: Any) -> dict[str, Any]:
    """Return a dict containing only keys whose values are not None.

    The generated Python SDK uses `OMIT` (`...`) as default sentinels for optional
    JSON body fields, so omitting unset keyword arguments preserves `OMIT` behavior.
    """
    return {k: v for k, v in kwargs.items() if v is not None}


def parse_iso_datetime(value: str, field_name: str) -> dt.datetime:
    """Parse an ISO 8601 timestamp string (supporting trailing 'Z') into datetime."""
    normalized = value.strip()
    if not normalized:
        raise InvalidHandlerArgumentsError(field_name, f'"{field_name}" must be a valid ISO 8601 timestamp')
    if normalized.endswith(("Z", "z")):
        normalized = normalized[:-1] + "+00:00"
    try:
        return dt.datetime.fromisoformat(normalized)
    except ValueError as exc:
        raise InvalidHandlerArgumentsError(
            field_name,
            f'"{field_name}" must be a valid ISO 8601 timestamp: {value}',
        ) from exc


def _optional_datetime(args: Mapping[str, Any], key: str) -> dt.datetime | None:
    raw = args.get(key)
    if raw is None:
        return None
    if isinstance(raw, dt.datetime):
        return raw
    return parse_iso_datetime(str(raw), key)


ToolCallBuilder = Callable[[Mapping[str, Any]], SdkCallSpec]


def _list_inboxes(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="inboxes",
        method="list",
        kwargs=compact_kwargs(
            limit=args.get("limit"),
            page_token=args.get("pageToken"),
        ),
    )


def _list_threads(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="threads",
        method="list",
        args=(args["inboxId"],),
        kwargs=compact_kwargs(
            limit=args.get("limit"),
            page_token=args.get("pageToken"),
            label=args.get("label"),
            query=args.get("query"),
            before=_optional_datetime(args, "before"),
            after=_optional_datetime(args, "after"),
            direction=args.get("direction"),
            unread_only=args.get("unreadOnly"),
            starred_only=args.get("starredOnly"),
            include_archived=args.get("includeArchived"),
        ),
    )


def _get_thread(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="threads",
        method="get",
        args=(args["inboxId"], args["threadId"]),
    )


def _list_messages(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="messages",
        method="list",
        args=(args["inboxId"],),
        kwargs=compact_kwargs(
            limit=args.get("limit"),
            page_token=args.get("pageToken"),
            thread_id=args.get("threadId"),
            label=args.get("label"),
            query=args.get("query"),
            before=_optional_datetime(args, "before"),
            after=_optional_datetime(args, "after"),
            direction=args.get("direction"),
            unread_only=args.get("unreadOnly"),
            starred_only=args.get("starredOnly"),
            include_archived=args.get("includeArchived"),
        ),
    )


def _get_message(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="messages",
        method="get",
        args=(args["inboxId"], args["messageId"]),
    )


def _list_smart_labels(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="smart_labels",
        method="list",
        kwargs=compact_kwargs(
            pod_id=args.get("podId"),
            inbox_id=args.get("inboxId"),
            enabled=args.get("enabled"),
        ),
    )


def _get_deliverability_summary(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="deliverability",
        method="summary",
        kwargs=compact_kwargs(
            pod_id=args.get("podId"),
            inbox_id=args.get("inboxId"),
            range=args.get("range"),
        ),
    )


def _list_suppressions(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="suppressions",
        method="list",
        kwargs=compact_kwargs(
            reason=args.get("reason"),
            query=args.get("query"),
            limit=args.get("limit"),
            cursor=args.get("cursor"),
        ),
    )


def _create_draft(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="drafts",
        method="create",
        args=(args["inboxId"],),
        kwargs=compact_kwargs(
            to=args.get("to"),
            cc=args.get("cc"),
            bcc=args.get("bcc"),
            reply_to=args.get("replyTo"),
            subject=args.get("subject"),
            text=args.get("text"),
            html=args.get("html"),
            headers=args.get("headers"),
            reply_to_message_id=args.get("replyToMessageId"),
            forward_message_id=args.get("forwardMessageId"),
            send_at=_optional_datetime(args, "sendAt"),
        ),
    )


def _update_draft(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="drafts",
        method="update",
        args=(args["inboxId"], args["draftId"]),
        kwargs=compact_kwargs(
            to=args.get("to"),
            cc=args.get("cc"),
            bcc=args.get("bcc"),
            reply_to=args.get("replyTo"),
            subject=args.get("subject"),
            text=args.get("text"),
            html=args.get("html"),
            headers=args.get("headers"),
            reply_to_message_id=args.get("replyToMessageId"),
            forward_message_id=args.get("forwardMessageId"),
            send_at=_optional_datetime(args, "sendAt"),
            expected_version=args.get("expectedVersion"),
        ),
    )


def _update_thread_state(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="threads",
        method="update_state",
        args=(args["inboxId"], args["threadId"]),
        kwargs=compact_kwargs(
            is_read=args.get("isRead"),
            is_starred=args.get("isStarred"),
            archived=args.get("archived"),
        ),
    )


def _update_thread_labels(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="labels",
        method="update_thread",
        args=(args["threadId"],),
        kwargs=compact_kwargs(
            add=args.get("add"),
            remove=args.get("remove"),
        ),
    )


def _send_email(args: Mapping[str, Any]) -> SdkCallSpec:
    idempotency_key = args.get("idempotencyKey") or str(uuid4())
    return SdkCallSpec(
        resource="messages",
        method="send",
        args=(args["inboxId"],),
        kwargs=compact_kwargs(
            idempotency_key=idempotency_key,
            to=args["to"],
            cc=args.get("cc"),
            bcc=args.get("bcc"),
            reply_to=args.get("replyTo"),
            subject=args.get("subject"),
            text=args.get("text"),
            html=args.get("html"),
            headers=args.get("headers"),
            include_signature=args.get("includeSignature"),
        ),
    )


def _reply_to_message(args: Mapping[str, Any]) -> SdkCallSpec:
    idempotency_key = args.get("idempotencyKey") or str(uuid4())
    return SdkCallSpec(
        resource="messages",
        method="reply",
        args=(args["inboxId"], args["messageId"]),
        kwargs=compact_kwargs(
            idempotency_key=idempotency_key,
            to=args.get("to"),
            cc=args.get("cc"),
            bcc=args.get("bcc"),
            reply_to=args.get("replyTo"),
            subject=args.get("subject"),
            text=args.get("text"),
            html=args.get("html"),
            headers=args.get("headers"),
            include_signature=args.get("includeSignature"),
        ),
    )


def _forward_message(args: Mapping[str, Any]) -> SdkCallSpec:
    idempotency_key = args.get("idempotencyKey") or str(uuid4())
    return SdkCallSpec(
        resource="messages",
        method="forward",
        args=(args["inboxId"], args["messageId"]),
        kwargs=compact_kwargs(
            idempotency_key=idempotency_key,
            to=args["to"],
            cc=args.get("cc"),
            bcc=args.get("bcc"),
            reply_to=args.get("replyTo"),
            subject=args.get("subject"),
            text=args.get("text"),
            html=args.get("html"),
            headers=args.get("headers"),
            include_signature=args.get("includeSignature"),
        ),
    )


def _send_draft(args: Mapping[str, Any]) -> SdkCallSpec:
    idempotency_key = args.get("idempotencyKey") or str(uuid4())
    return SdkCallSpec(
        resource="drafts",
        method="send",
        args=(args["inboxId"], args["draftId"]),
        kwargs=compact_kwargs(
            idempotency_key=idempotency_key,
            expected_version=args.get("expectedVersion"),
        ),
    )


def _preview_smart_label(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="smart_labels",
        method="preview",
        kwargs=compact_kwargs(
            prompt=args["prompt"],
            min_confidence=args.get("minConfidence"),
            pod_id=args.get("podId"),
            inbox_id=args.get("inboxId"),
            limit=args.get("limit"),
        ),
    )


def _create_suppression(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="suppressions",
        method="create",
        kwargs=compact_kwargs(
            email=args["email"],
            reason=args.get("reason"),
            note=args.get("note"),
        ),
    )


EMAIL_HANDLERS: dict[str, ToolCallBuilder] = {
    "list_inboxes": _list_inboxes,
    "list_threads": _list_threads,
    "get_thread": _get_thread,
    "list_messages": _list_messages,
    "get_message": _get_message,
    "list_smart_labels": _list_smart_labels,
    "get_deliverability_summary": _get_deliverability_summary,
    "list_suppressions": _list_suppressions,
    "create_draft": _create_draft,
    "update_draft": _update_draft,
    "update_thread_state": _update_thread_state,
    "update_thread_labels": _update_thread_labels,
    "send_email": _send_email,
    "reply_to_message": _reply_to_message,
    "forward_message": _forward_message,
    "send_draft": _send_draft,
    "preview_smart_label": _preview_smart_label,
    "create_suppression": _create_suppression,
}
