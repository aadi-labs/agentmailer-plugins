from __future__ import annotations

import base64
import hashlib
import hmac
import json
import unittest

from agentmailer.webhook_verification import (
    WebhookSignatureError,
    parse_webhook_event,
    verify_webhook_signature,
)

RAW_KEY = b"super-secret-agentmailer-key-0123"
SECRET = f"whsec_{base64.b64encode(RAW_KEY).decode('ascii')}"
NOW = 1_760_000_000
EVENT_PAYLOAD = json.dumps(
    {
        "id": "evt_01JXYZ",
        "cursor": "42",
        "type": "message.received",
        "organizationId": "org_123",
        "podId": "pod_456",
        "occurredAt": "2026-12-21T00:00:00.000Z",
        "data": {"messageId": "msg_789", "subject": "Hello"},
    }
)


def sign(
    webhook_id: str,
    timestamp: str,
    payload: str | bytes,
    key: bytes = RAW_KEY,
) -> str:
    payload_bytes = payload.encode("utf-8") if isinstance(payload, str) else payload
    mac = hmac.new(key, f"{webhook_id}.{timestamp}.".encode("utf-8"), hashlib.sha256)
    mac.update(payload_bytes)
    return f"v1,{base64.b64encode(mac.digest()).decode('ascii')}"


class WebhookVerificationTest(unittest.TestCase):
    def assert_error_code(self, code: str, fn) -> None:
        with self.assertRaises(WebhookSignatureError) as ctx:
            fn()
        self.assertEqual(ctx.exception.code, code)

    def test_accepts_svix_headers_with_whsec_secret(self) -> None:
        headers = {
            "svix-id": "msg_01",
            "svix-timestamp": str(NOW),
            "svix-signature": sign("msg_01", str(NOW), EVENT_PAYLOAD),
        }
        self.assertTrue(
            verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers=headers,
                secret=SECRET,
                now_seconds=NOW,
            )
        )

    def test_accepts_webhook_headers_case_insensitively_and_bytes(self) -> None:
        sig = sign("msg_02", str(NOW - 30), EVENT_PAYLOAD)
        headers = {
            "Webhook-Id": "msg_02",
            "WEBHOOK-TIMESTAMP": str(NOW - 30),
            "webhook-Signature": [sig],
        }
        self.assertTrue(
            verify_webhook_signature(
                payload=EVENT_PAYLOAD.encode("utf-8"),
                headers=headers,
                secret=base64.b64encode(RAW_KEY).decode("ascii"),
                now_seconds=NOW,
            )
        )

    def test_prefers_svix_over_webhook_headers(self) -> None:
        headers = {
            "svix-id": "msg_primary",
            "svix-timestamp": str(NOW),
            "svix-signature": sign("msg_primary", str(NOW), EVENT_PAYLOAD),
            "webhook-id": "msg_wrong",
            "webhook-timestamp": str(NOW - 9999),
            "webhook-signature": "v1,invalid",
        }
        self.assertTrue(
            verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers=headers,
                secret=SECRET,
                now_seconds=NOW,
            )
        )

    def test_supports_multi_signature_rotation_and_ignores_non_v1(self) -> None:
        old_sig = sign(
            "msg_rot",
            str(NOW),
            EVENT_PAYLOAD,
            b"old-rotated-key-value-9876543210",
        )
        current_sig = sign("msg_rot", str(NOW), EVENT_PAYLOAD)
        headers = {
            "svix-id": "msg_rot",
            "svix-timestamp": str(NOW),
            "svix-signature": f"v2,AAAA {old_sig} {current_sig}",
        }
        self.assertTrue(
            verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers=headers,
                secret=SECRET,
                now_seconds=NOW,
            )
        )

    def test_rejects_tampered_raw_body_and_reserialized_whitespace(self) -> None:
        headers = {
            "svix-id": "msg_tamper",
            "svix-timestamp": str(NOW),
            "svix-signature": sign("msg_tamper", str(NOW), EVENT_PAYLOAD),
        }
        pretty = json.dumps(json.loads(EVENT_PAYLOAD), indent=2)
        self.assert_error_code(
            "invalid_signature",
            lambda: verify_webhook_signature(
                payload=pretty,
                headers=headers,
                secret=SECRET,
                now_seconds=NOW,
            ),
        )
        self.assert_error_code(
            "invalid_signature",
            lambda: verify_webhook_signature(
                payload=EVENT_PAYLOAD.replace("Hello", "Tampered").encode("utf-8"),
                headers=headers,
                secret=SECRET,
                now_seconds=NOW,
            ),
        )

    def test_enforces_replay_window_and_timestamp_validation(self) -> None:
        for delta in (-301, 301):
            ts = str(NOW + delta)
            self.assert_error_code(
                "timestamp_out_of_tolerance",
                lambda ts=ts: verify_webhook_signature(
                    payload=EVENT_PAYLOAD,
                    headers={
                        "svix-id": "msg_window",
                        "svix-timestamp": ts,
                        "svix-signature": sign("msg_window", ts, EVENT_PAYLOAD),
                    },
                    secret=SECRET,
                    now_seconds=NOW,
                ),
            )

        edge_ts = str(NOW - 300)
        self.assertTrue(
            verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers={
                    "svix-id": "msg_edge",
                    "svix-timestamp": edge_ts,
                    "svix-signature": sign("msg_edge", edge_ts, EVENT_PAYLOAD),
                },
                secret=SECRET,
                now_seconds=NOW,
            )
        )

        self.assert_error_code(
            "invalid_timestamp",
            lambda: verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers={
                    "svix-id": "msg_badts",
                    "svix-timestamp": "1760000000.5",
                    "svix-signature": sign("msg_badts", "1760000000.5", EVENT_PAYLOAD),
                },
                secret=SECRET,
                now_seconds=NOW,
            ),
        )
        self.assert_error_code(
            "invalid_timestamp",
            lambda: verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers={
                    "svix-id": "msg_bool",
                    "svix-timestamp": str(NOW),
                    "svix-signature": sign("msg_bool", str(NOW), EVENT_PAYLOAD),
                },
                secret=SECRET,
                tolerance_seconds=True,
                now_seconds=NOW,
            ),
        )
        arabic_indic_ts = "١٧٠٠٠٠٠٠٠٠"
        self.assert_error_code(
            "invalid_timestamp",
            lambda: verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers={
                    "svix-id": "msg_unicode_ts",
                    "svix-timestamp": arabic_indic_ts,
                    "svix-signature": sign("msg_unicode_ts", arabic_indic_ts, EVENT_PAYLOAD),
                },
                secret=SECRET,
                now_seconds=NOW,
            ),
        )

    def test_rejects_missing_headers_and_invalid_secrets(self) -> None:
        self.assert_error_code(
            "missing_header",
            lambda: verify_webhook_signature(
                payload=EVENT_PAYLOAD,
                headers={"svix-id": "only-id"},
                secret=SECRET,
                now_seconds=NOW,
            ),
        )
        for bad_secret in ("whsec_", "whsec_not-valid-base64!!!"):
            self.assert_error_code(
                "invalid_secret",
                lambda s=bad_secret: verify_webhook_signature(
                    payload=EVENT_PAYLOAD,
                    headers={
                        "svix-id": "msg_sec",
                        "svix-timestamp": str(NOW),
                        "svix-signature": "v1,AAAA",
                    },
                    secret=s,
                    now_seconds=NOW,
                ),
            )

    def test_parse_webhook_event_valid_and_invalid_payloads(self) -> None:
        event = parse_webhook_event(
            payload=EVENT_PAYLOAD,
            headers={
                "svix-id": "msg_parse",
                "svix-timestamp": str(NOW),
                "svix-signature": sign("msg_parse", str(NOW), EVENT_PAYLOAD),
            },
            secret=SECRET,
            now_seconds=NOW,
        )
        self.assertEqual(event["id"], "evt_01JXYZ")
        self.assertEqual(event["type"], "message.received")
        self.assertEqual(event["data"], {"messageId": "msg_789", "subject": "Hello"})

        for bad_payload in ("{not-json", json.dumps({"id": "evt_1"}), b"\xff\xfe"):
            self.assert_error_code(
                "invalid_payload",
                lambda p=bad_payload: parse_webhook_event(
                    payload=p,
                    headers={
                        "svix-id": "msg_bad",
                        "svix-timestamp": str(NOW),
                        "svix-signature": sign("msg_bad", str(NOW), p),
                    },
                    secret=SECRET,
                    now_seconds=NOW,
                ),
            )


if __name__ == "__main__":
    unittest.main()
