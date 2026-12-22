from __future__ import annotations

import base64
import binascii
import hashlib
import hmac
import json
import math
import re
import time
from typing import Any, Mapping, Optional, Sequence, Union

DEFAULT_TOLERANCE_SECONDS = 300
_BASE64_PATTERN = re.compile(
    r"^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$"
)
_INTEGER_SECONDS_PATTERN = re.compile(r"^[0-9]+$")
_MAX_SAFE_INTEGER = (1 << 53) - 1
_REQUIRED_ENVELOPE_STRINGS = (
    "id",
    "cursor",
    "type",
    "organizationId",
    "podId",
    "occurredAt",
)

WebhookPayload = Union[str, bytes, bytearray, memoryview]
WebhookHeaderValue = Union[str, Sequence[str], None]
WebhookHeaders = Mapping[str, WebhookHeaderValue]


class WebhookSignatureError(ValueError):
    """Typed error raised when webhook signature or payload verification fails."""

    def __init__(self, code: str, message: str) -> None:
        super().__init__(message)
        self.code = code


def verify_webhook_signature(
    *,
    payload: WebhookPayload,
    headers: WebhookHeaders,
    secret: str,
    tolerance_seconds: Union[int, float] = DEFAULT_TOLERANCE_SECONDS,
    now_seconds: Optional[Union[int, float]] = None,
) -> bool:
    """Verify a Standard Webhooks / Svix v1 HMAC-SHA256 signature over raw bytes."""
    tolerance, now = _validate_timing(tolerance_seconds, now_seconds)
    webhook_id, timestamp, signature_header = _extract_webhook_headers(headers)
    _verify_timestamp(timestamp, now, tolerance)

    key_bytes = _decode_secret(secret)
    expected = _compute_expected_digest(key_bytes, webhook_id, timestamp, payload)
    if not _has_matching_v1_signature(signature_header, expected):
        raise WebhookSignatureError(
            "invalid_signature",
            "No matching v1 webhook signature found",
        )
    return True


def parse_webhook_event(
    *,
    payload: WebhookPayload,
    headers: WebhookHeaders,
    secret: str,
    tolerance_seconds: Union[int, float] = DEFAULT_TOLERANCE_SECONDS,
    now_seconds: Optional[Union[int, float]] = None,
) -> dict[str, Any]:
    """Verify a webhook signature and return the parsed event envelope dictionary."""
    verify_webhook_signature(
        payload=payload,
        headers=headers,
        secret=secret,
        tolerance_seconds=tolerance_seconds,
        now_seconds=now_seconds,
    )
    try:
        text = (
            payload
            if isinstance(payload, str)
            else _to_payload_bytes(payload).decode("utf-8")
        )
        parsed = json.loads(text)
    except (json.JSONDecodeError, UnicodeDecodeError) as error:
        raise WebhookSignatureError(
            "invalid_payload",
            "Webhook payload is not valid JSON",
        ) from error
    return _validate_envelope(parsed)


def _validate_envelope(parsed: Any) -> dict[str, Any]:
    if not isinstance(parsed, dict):
        raise WebhookSignatureError(
            "invalid_payload",
            "Webhook payload must be a JSON object",
        )
    for field in _REQUIRED_ENVELOPE_STRINGS:
        value = parsed.get(field)
        if not isinstance(value, str) or len(value) == 0:
            raise WebhookSignatureError(
                "invalid_payload",
                f'Webhook payload is missing required string field "{field}"',
            )
    if not isinstance(parsed.get("data"), dict):
        raise WebhookSignatureError(
            "invalid_payload",
            'Webhook payload is missing required object field "data"',
        )
    return parsed


def _is_finite_number(value: Any) -> bool:
    return (
        isinstance(value, (int, float))
        and not isinstance(value, bool)
        and math.isfinite(value)
    )


def _validate_timing(
    tolerance_seconds: Union[int, float],
    now_seconds: Optional[Union[int, float]],
) -> tuple[float, float]:
    if not _is_finite_number(tolerance_seconds) or tolerance_seconds < 0:
        raise WebhookSignatureError(
            "invalid_timestamp",
            "tolerance_seconds must be a non-negative finite number",
        )
    resolved_now = time.time() if now_seconds is None else now_seconds
    if not _is_finite_number(resolved_now):
        raise WebhookSignatureError(
            "invalid_timestamp",
            "now_seconds must be a finite number",
        )
    return float(tolerance_seconds), float(resolved_now)


def _extract_webhook_headers(headers: WebhookHeaders) -> tuple[str, str, str]:
    webhook_id = _pick_header(headers, "svix-id", "webhook-id")
    timestamp = _pick_header(headers, "svix-timestamp", "webhook-timestamp")
    signature_header = _pick_header(headers, "svix-signature", "webhook-signature")
    if not webhook_id or not timestamp or not signature_header:
        raise WebhookSignatureError(
            "missing_header",
            "Missing required webhook signature headers",
        )
    return webhook_id, timestamp, signature_header


def _pick_header(
    headers: WebhookHeaders, primary: str, fallback: str
) -> Optional[str]:
    first = _read_header(headers, primary)
    if first and first.strip():
        return first.strip()
    second = _read_header(headers, fallback)
    if second and second.strip():
        return second.strip()
    return None


def _read_header(headers: WebhookHeaders, name: str) -> Optional[str]:
    target = name.lower()
    for key, value in headers.items():
        if key.lower() != target:
            continue
        return _normalize_header_value(value)
    return None


def _normalize_header_value(value: WebhookHeaderValue) -> Optional[str]:
    if isinstance(value, str):
        return value
    if isinstance(value, Sequence) and not isinstance(value, (bytes, bytearray)):
        return " ".join(str(item) for item in value)
    return None


def _verify_timestamp(
    timestamp: str, now_seconds: float, tolerance_seconds: float
) -> None:
    if not _INTEGER_SECONDS_PATTERN.match(timestamp):
        raise WebhookSignatureError(
            "invalid_timestamp",
            "Webhook timestamp must be integer Unix seconds",
        )
    parsed = int(timestamp, 10)
    if parsed > _MAX_SAFE_INTEGER:
        raise WebhookSignatureError(
            "invalid_timestamp",
            "Webhook timestamp exceeds safe integer bounds",
        )
    if abs(now_seconds - parsed) > tolerance_seconds:
        raise WebhookSignatureError(
            "timestamp_out_of_tolerance",
            "Webhook timestamp is outside the allowed tolerance window",
        )


def _decode_secret(secret: str) -> bytes:
    raw = secret[len("whsec_") :] if secret.startswith("whsec_") else secret
    decoded = _decode_base64_strict(raw)
    if decoded is None:
        raise WebhookSignatureError(
            "invalid_secret",
            "Webhook secret must be valid non-empty base64",
        )
    return decoded


def _decode_base64_strict(value: str) -> Optional[bytes]:
    if not value or not _BASE64_PATTERN.match(value):
        return None
    try:
        decoded = base64.b64decode(value, validate=True)
    except (binascii.Error, ValueError):
        return None
    if not decoded or base64.b64encode(decoded).decode("ascii") != value:
        return None
    return decoded


def _to_payload_bytes(payload: WebhookPayload) -> bytes:
    if isinstance(payload, str):
        return payload.encode("utf-8")
    if isinstance(payload, bytes):
        return payload
    return bytes(payload)


def _compute_expected_digest(
    key_bytes: bytes,
    webhook_id: str,
    timestamp: str,
    payload: WebhookPayload,
) -> bytes:
    signed_prefix = f"{webhook_id}.{timestamp}.".encode("utf-8")
    mac = hmac.new(key_bytes, signed_prefix, hashlib.sha256)
    mac.update(_to_payload_bytes(payload))
    return mac.digest()


def _has_matching_v1_signature(signature_header: str, expected: bytes) -> bool:
    matched = False
    for token in signature_header.strip().split():
        if not token.startswith("v1,"):
            continue
        candidate = _decode_base64_strict(token[3:])
        if candidate is None or len(candidate) != len(expected):
            continue
        if hmac.compare_digest(candidate, expected):
            matched = True
    return matched
