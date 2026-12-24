from __future__ import annotations

from typing import Any, Mapping
from urllib.parse import urlparse
from uuid import uuid4

from .handlers_email import (
    InvalidHandlerArgumentsError,
    ToolCallBuilder,
    compact_kwargs,
    parse_iso_datetime,
)
from .types import SdkCallSpec, ValidationIssue


def _is_valid_http_url(url: str) -> bool:
    try:
        parsed = urlparse(url)
    except ValueError:
        return False
    return parsed.scheme in ("http", "https") and bool(parsed.netloc)


def validate_cross_field_arguments(
    tool_name: str,
    args: Mapping[str, Any],
) -> tuple[ValidationIssue, ...]:
    """Run semantic cross-field checks in Step 2 (before Step 4 approval hooks)."""
    issues: list[ValidationIssue] = []

    if tool_name in ("send_a2a_message", "call_external_a2a_agent"):
        text = args.get("text")
        parts = args.get("parts")
        has_text = isinstance(text, str) and len(text) > 0
        has_parts = isinstance(parts, list) and len(parts) > 0
        if not has_text and not has_parts:
            issues.append(
                ValidationIssue(
                    path="text",
                    message=f'{tool_name} requires either "text" or non-empty "parts"',
                )
            )
        if tool_name == "call_external_a2a_agent":
            target_url = args.get("targetCardUrl")
            if isinstance(target_url, str) and not _is_valid_http_url(target_url):
                issues.append(
                    ValidationIssue(
                        path="targetCardUrl",
                        message='"targetCardUrl" must be a valid http:// or https:// URL',
                    )
                )

    elif tool_name == "create_a2a_push_config":
        url = args.get("url")
        if isinstance(url, str) and not _is_valid_http_url(url):
            issues.append(
                ValidationIssue(
                    path="url",
                    message='"url" must be a valid http:// or https:// URL',
                )
            )
        has_credentials = args.get("authCredentials") is not None
        schemes = args.get("authSchemes")
        has_schemes = isinstance(schemes, list) and len(schemes) > 0
        if has_credentials and not has_schemes:
            issues.append(
                ValidationIssue(
                    path="authSchemes",
                    message='"authSchemes" is required when "authCredentials" is provided',
                )
            )

    elif tool_name == "update_a2a_task":
        text = args.get("text")
        parts = args.get("parts")
        has_message_content = (isinstance(text, str) and len(text) > 0) or (
            isinstance(parts, list) and len(parts) > 0
        )
        if not has_message_content:
            if args.get("role") is not None:
                issues.append(
                    ValidationIssue(
                        path="role",
                        message='"role" requires "text" or non-empty "parts" to attach a status message',
                    )
                )
            if args.get("messageId") is not None:
                issues.append(
                    ValidationIssue(
                        path="messageId",
                        message='"messageId" requires "text" or non-empty "parts" to attach a status message',
                    )
                )

    elif tool_name in ("list_threads", "list_messages"):
        for dt_field in ("before", "after"):
            raw = args.get(dt_field)
            if isinstance(raw, str):
                try:
                    parse_iso_datetime(raw, dt_field)
                except InvalidHandlerArgumentsError as exc:
                    issues.append(ValidationIssue(path=exc.path, message=exc.message))

    elif tool_name in ("create_draft", "update_draft"):
        raw = args.get("sendAt")
        if isinstance(raw, str):
            try:
                parse_iso_datetime(raw, "sendAt")
            except InvalidHandlerArgumentsError as exc:
                issues.append(ValidationIssue(path=exc.path, message=exc.message))

    return tuple(issues)


def _build_wire_parts(
    text: str | None,
    parts: list[dict[str, Any]] | None,
) -> list[dict[str, Any]]:
    resolved: list[dict[str, Any]] = []
    if text is not None:
        resolved.append({"text": text})
    if parts is not None:
        for part in parts:
            resolved.append(dict(part))
    return resolved


def _part_to_sdk_dict(part: Mapping[str, Any]) -> dict[str, Any]:
    """Convert camelCase A2A part dict to snake_case fields matching generated SDK models."""
    out: dict[str, Any] = {}
    for key, value in part.items():
        if key == "mediaType":
            out["media_type"] = value
        else:
            out[key] = value
    return out


def _build_sdk_parts(
    text: str | None,
    parts: list[dict[str, Any]] | None,
) -> list[dict[str, Any]]:
    resolved: list[dict[str, Any]] = []
    if text is not None:
        resolved.append({"text": text})
    if parts is not None:
        for part in parts:
            resolved.append(_part_to_sdk_dict(part))
    return resolved


def _artifact_to_sdk_dict(artifact: Mapping[str, Any]) -> dict[str, Any]:
    out: dict[str, Any] = {
        "artifact_id": artifact["artifactId"],
        "parts": [_part_to_sdk_dict(p) for p in artifact["parts"]],
    }
    if "name" in artifact:
        out["name"] = artifact["name"]
    if "description" in artifact:
        out["description"] = artifact["description"]
    if "metadata" in artifact:
        out["metadata"] = artifact["metadata"]
    if "extensions" in artifact:
        out["extensions"] = artifact["extensions"]
    return out


def _lookup_contacts(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="contacts",
        method="lookup",
        kwargs=compact_kwargs(
            email=args.get("email"),
            email_contains=args.get("emailContains"),
            email_domain=args.get("emailDomain"),
            a2a_handle=args.get("a2aHandle"),
            a2a_card_url=args.get("a2aCardUrl"),
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _resolve_peer(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="peers",
        method="resolve",
        kwargs=compact_kwargs(
            email=args.get("email"),
            handle=args.get("handle"),
            contact_id=args.get("contactId"),
            inbox_id=args.get("inboxId"),
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _get_a2a_agent_card(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="a2a",
        method="get_agent_card",
        args=(args["handle"],),
        kwargs=compact_kwargs(
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _list_a2a_tasks(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="a2a",
        method="list_tasks",
        kwargs=compact_kwargs(
            direction=args.get("direction"),
            state=args.get("state"),
            context_id=args.get("contextId"),
            peer_handle=args.get("peerHandle"),
            history_length=args.get("historyLength"),
            limit=args.get("limit"),
            page_token=args.get("pageToken"),
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _get_a2a_task(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="a2a",
        method="get_task",
        args=(args["taskId"],),
        kwargs=compact_kwargs(
            history_length=args.get("historyLength"),
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _send_a2a_message(args: Mapping[str, Any]) -> SdkCallSpec:
    parts = _build_wire_parts(args.get("text"), args.get("parts"))
    if not parts:
        raise InvalidHandlerArgumentsError(
            "text",
            'send_a2a_message requires either "text" or non-empty "parts"',
        )

    message_id = args.get("messageId") or str(uuid4())
    message = compact_kwargs(
        messageId=message_id,
        role="ROLE_USER",
        parts=parts,
        taskId=args.get("taskId"),
        contextId=args.get("contextId"),
        metadata=args.get("metadata"),
    )
    params: dict[str, Any] = {"message": message}
    if args.get("historyLength") is not None:
        params["configuration"] = {"historyLength": args["historyLength"]}

    return SdkCallSpec(
        resource="a2a",
        method="send_task",
        args=(args["handle"],),
        kwargs=compact_kwargs(
            a2a_version="1.0",
            jsonrpc="2.0",
            method="SendMessage",
            id=str(uuid4()),
            params=params,
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _update_a2a_task(args: Mapping[str, Any]) -> SdkCallSpec:
    parts = _build_sdk_parts(args.get("text"), args.get("parts"))
    message: dict[str, Any] | None = None
    if parts:
        message = {
            "message_id": args.get("messageId") or str(uuid4()),
            "role": args.get("role") or "ROLE_AGENT",
            "parts": parts,
        }

    raw_artifacts = args.get("artifacts")
    artifacts = (
        [_artifact_to_sdk_dict(a) for a in raw_artifacts]
        if raw_artifacts is not None
        else None
    )

    return SdkCallSpec(
        resource="a2a",
        method="update_task",
        args=(args["taskId"],),
        kwargs=compact_kwargs(
            state=args["state"],
            message=message,
            artifacts=artifacts,
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _call_external_a2a_agent(args: Mapping[str, Any]) -> SdkCallSpec:
    parts = _build_sdk_parts(args.get("text"), args.get("parts"))
    if not parts:
        raise InvalidHandlerArgumentsError(
            "text",
            'call_external_a2a_agent requires either "text" or non-empty "parts"',
        )

    message = compact_kwargs(
        message_id=args.get("messageId") or str(uuid4()),
        role="ROLE_USER",
        parts=parts,
        context_id=args.get("contextId"),
        task_id=args.get("taskId"),
    )

    return SdkCallSpec(
        resource="a2a",
        method="call_external",
        kwargs=compact_kwargs(
            target_card_url=args["targetCardUrl"],
            message=message,
            context_id=args.get("contextId"),
            metadata=args.get("metadata"),
            remote_authorization=args.get("remoteAuthorization"),
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _create_a2a_push_config(args: Mapping[str, Any]) -> SdkCallSpec:
    auth_schemes = args.get("authSchemes")
    auth_credentials = args.get("authCredentials")
    if auth_credentials is not None and not auth_schemes:
        raise InvalidHandlerArgumentsError(
            "authSchemes",
            '"authSchemes" is required when "authCredentials" is provided',
        )

    authentication = (
        compact_kwargs(schemes=auth_schemes, credentials=auth_credentials)
        if auth_schemes is not None
        else None
    )

    return SdkCallSpec(
        resource="a2a",
        method="create_push_config",
        args=(args["taskId"],),
        kwargs=compact_kwargs(
            url=args["url"],
            id=args.get("id"),
            token=args.get("token"),
            authentication=authentication,
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


def _link_thread_to_a2a_context(args: Mapping[str, Any]) -> SdkCallSpec:
    return SdkCallSpec(
        resource="conversation_links",
        method="create",
        kwargs=compact_kwargs(
            email_thread_id=args["emailThreadId"],
            a2a_context_id=args["a2aContextId"],
            note=args.get("note"),
            agent_mailer_identity=args.get("callerHandle"),
        ),
    )


A2A_HANDLERS: dict[str, ToolCallBuilder] = {
    "lookup_contacts": _lookup_contacts,
    "resolve_peer": _resolve_peer,
    "get_a2a_agent_card": _get_a2a_agent_card,
    "list_a2a_tasks": _list_a2a_tasks,
    "get_a2a_task": _get_a2a_task,
    "send_a2a_message": _send_a2a_message,
    "update_a2a_task": _update_a2a_task,
    "call_external_a2a_agent": _call_external_a2a_agent,
    "create_a2a_push_config": _create_a2a_push_config,
    "link_thread_to_a2a_context": _link_thread_to_a2a_context,
}
