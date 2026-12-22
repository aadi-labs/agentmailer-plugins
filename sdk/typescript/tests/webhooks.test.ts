import { createHmac } from "node:crypto";
import { describe, expect, it } from "vitest";

import {
  WebhookSignatureError,
  parseWebhookEvent,
  verifyWebhookSignature,
} from "../src/webhooks.js";

const RAW_KEY = Buffer.from("super-secret-agentmailer-key-0123", "utf8");
const SECRET = `whsec_${RAW_KEY.toString("base64")}`;
const NOW = 1_760_000_000;
const EVENT_PAYLOAD = JSON.stringify({
  id: "evt_01JXYZ",
  cursor: "42",
  type: "message.received",
  organizationId: "org_123",
  podId: "pod_456",
  occurredAt: "2026-12-21T00:00:00.000Z",
  data: { messageId: "msg_789", subject: "Hello" },
});

function sign(
  id: string,
  timestamp: string,
  payload: string | Uint8Array,
  key: Buffer = RAW_KEY,
): string {
  const digest = createHmac("sha256", key)
    .update(Buffer.from(`${id}.${timestamp}.`, "utf8"))
    .update(
      typeof payload === "string"
        ? Buffer.from(payload, "utf8")
        : Buffer.from(payload),
    )
    .digest("base64");
  return `v1,${digest}`;
}

function expectCode(fn: () => unknown, code: string): void {
  try {
    fn();
  } catch (error) {
    expect(error).toBeInstanceOf(WebhookSignatureError);
    expect((error as WebhookSignatureError).code).toBe(code);
    return;
  }
  throw new Error(`Expected WebhookSignatureError(${code})`);
}

describe("verifyWebhookSignature", () => {
  it("accepts valid svix-* headers with whsec_ secret", () => {
    const headers = {
      "svix-id": "msg_01",
      "svix-timestamp": String(NOW),
      "svix-signature": sign("msg_01", String(NOW), EVENT_PAYLOAD),
    };
    expect(
      verifyWebhookSignature({
        payload: EVENT_PAYLOAD,
        headers,
        secret: SECRET,
        nowSeconds: NOW,
      }),
    ).toBe(true);
  });

  it("accepts Standard Webhooks webhook-* headers case-insensitively and Headers instance", () => {
    const sig = sign("msg_02", String(NOW - 30), EVENT_PAYLOAD);
    const recordHeaders = {
      "Webhook-Id": "msg_02",
      "WEBHOOK-TIMESTAMP": String(NOW - 30),
      "webhook-Signature": [sig],
    };
    expect(
      verifyWebhookSignature({
        payload: EVENT_PAYLOAD,
        headers: recordHeaders,
        secret: RAW_KEY.toString("base64"),
        nowSeconds: NOW,
      }),
    ).toBe(true);

    const fetchHeaders = new Headers({
      "Webhook-ID": "msg_02",
      "Webhook-Timestamp": String(NOW - 30),
      "Webhook-Signature": sig,
    });
    expect(
      verifyWebhookSignature({
        payload: new TextEncoder().encode(EVENT_PAYLOAD),
        headers: fetchHeaders,
        secret: SECRET,
        nowSeconds: NOW,
      }),
    ).toBe(true);
  });

  it("prefers svix-* over webhook-* when both header sets exist", () => {
    const headers = {
      "svix-id": "msg_primary",
      "svix-timestamp": String(NOW),
      "svix-signature": sign("msg_primary", String(NOW), EVENT_PAYLOAD),
      "webhook-id": "msg_wrong",
      "webhook-timestamp": String(NOW - 9999),
      "webhook-signature": "v1,invalid",
    };
    expect(
      verifyWebhookSignature({
        payload: EVENT_PAYLOAD,
        headers,
        secret: SECRET,
        nowSeconds: NOW,
      }),
    ).toBe(true);
  });

  it("supports multi-signature rotation and ignores non-v1 tokens", () => {
    const oldSig = sign(
      "msg_rot",
      String(NOW),
      EVENT_PAYLOAD,
      Buffer.from("old-rotated-key-value-9876543210", "utf8"),
    );
    const currentSig = sign("msg_rot", String(NOW), EVENT_PAYLOAD);
    const headers = {
      "svix-id": "msg_rot",
      "svix-timestamp": String(NOW),
      "svix-signature": `v2,AAAA ${oldSig} ${currentSig}`,
    };
    expect(
      verifyWebhookSignature({
        payload: EVENT_PAYLOAD,
        headers,
        secret: SECRET,
        nowSeconds: NOW,
      }),
    ).toBe(true);
  });

  it("rejects tampered raw payload including whitespace re-serialization", () => {
    const headers = {
      "svix-id": "msg_tamper",
      "svix-timestamp": String(NOW),
      "svix-signature": sign("msg_tamper", String(NOW), EVENT_PAYLOAD),
    };
    expectCode(
      () =>
        verifyWebhookSignature({
          payload: JSON.stringify(JSON.parse(EVENT_PAYLOAD), null, 2),
          headers,
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "invalid_signature",
    );
    expectCode(
      () =>
        verifyWebhookSignature({
          payload: Buffer.from(EVENT_PAYLOAD.replace("Hello", "Tampered")),
          headers,
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "invalid_signature",
    );
  });

  it("enforces replay window tolerance and strict integer timestamps", () => {
    const oldTs = String(NOW - 301);
    expectCode(
      () =>
        verifyWebhookSignature({
          payload: EVENT_PAYLOAD,
          headers: {
            "svix-id": "msg_old",
            "svix-timestamp": oldTs,
            "svix-signature": sign("msg_old", oldTs, EVENT_PAYLOAD),
          },
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "timestamp_out_of_tolerance",
    );

    const futureTs = String(NOW + 301);
    expectCode(
      () =>
        verifyWebhookSignature({
          payload: EVENT_PAYLOAD,
          headers: {
            "svix-id": "msg_future",
            "svix-timestamp": futureTs,
            "svix-signature": sign("msg_future", futureTs, EVENT_PAYLOAD),
          },
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "timestamp_out_of_tolerance",
    );

    const edgeTs = String(NOW - 300);
    expect(
      verifyWebhookSignature({
        payload: EVENT_PAYLOAD,
        headers: {
          "svix-id": "msg_edge",
          "svix-timestamp": edgeTs,
          "svix-signature": sign("msg_edge", edgeTs, EVENT_PAYLOAD),
        },
        secret: SECRET,
        nowSeconds: NOW,
      }),
    ).toBe(true);

    expectCode(
      () =>
        verifyWebhookSignature({
          payload: EVENT_PAYLOAD,
          headers: {
            "svix-id": "msg_badts",
            "svix-timestamp": "1760000000.5",
            "svix-signature": sign("msg_badts", "1760000000.5", EVENT_PAYLOAD),
          },
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "invalid_timestamp",
    );

    expectCode(
      () =>
        verifyWebhookSignature({
          payload: EVENT_PAYLOAD,
          headers: {
            "svix-id": "msg_badtol",
            "svix-timestamp": String(NOW),
            "svix-signature": sign("msg_badtol", String(NOW), EVENT_PAYLOAD),
          },
          secret: SECRET,
          toleranceSeconds: -1,
          nowSeconds: NOW,
        }),
      "invalid_timestamp",
    );
  });

  it("rejects missing headers and invalid or empty secrets", () => {
    expectCode(
      () =>
        verifyWebhookSignature({
          payload: EVENT_PAYLOAD,
          headers: { "svix-id": "only-id" },
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "missing_header",
    );
    expectCode(
      () =>
        verifyWebhookSignature({
          payload: EVENT_PAYLOAD,
          headers: {
            "svix-id": "msg_sec",
            "svix-timestamp": String(NOW),
            "svix-signature": "v1,AAAA",
          },
          secret: "whsec_not-valid-base64!!!",
          nowSeconds: NOW,
        }),
      "invalid_secret",
    );
    expectCode(
      () =>
        verifyWebhookSignature({
          payload: EVENT_PAYLOAD,
          headers: {
            "svix-id": "msg_sec2",
            "svix-timestamp": String(NOW),
            "svix-signature": "v1,AAAA",
          },
          secret: "whsec_",
          nowSeconds: NOW,
        }),
      "invalid_secret",
    );
  });
});

describe("parseWebhookEvent", () => {
  it("verifies and returns the parsed event envelope", () => {
    const event = parseWebhookEvent({
      payload: EVENT_PAYLOAD,
      headers: {
        "svix-id": "msg_parse",
        "svix-timestamp": String(NOW),
        "svix-signature": sign("msg_parse", String(NOW), EVENT_PAYLOAD),
      },
      secret: SECRET,
      nowSeconds: NOW,
    });
    expect(event.id).toBe("evt_01JXYZ");
    expect(event.type).toBe("message.received");
    expect(event.data).toEqual({ messageId: "msg_789", subject: "Hello" });
  });

  it("rejects malformed JSON or incomplete envelope after signature verification", () => {
    const badJson = "{not-json";
    expectCode(
      () =>
        parseWebhookEvent({
          payload: badJson,
          headers: {
            "svix-id": "msg_json",
            "svix-timestamp": String(NOW),
            "svix-signature": sign("msg_json", String(NOW), badJson),
          },
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "invalid_payload",
    );

    const incomplete = JSON.stringify({ id: "evt_1" });
    expectCode(
      () =>
        parseWebhookEvent({
          payload: incomplete,
          headers: {
            "svix-id": "msg_inc",
            "svix-timestamp": String(NOW),
            "svix-signature": sign("msg_inc", String(NOW), incomplete),
          },
          secret: SECRET,
          nowSeconds: NOW,
        }),
      "invalid_payload",
    );
  });
});
