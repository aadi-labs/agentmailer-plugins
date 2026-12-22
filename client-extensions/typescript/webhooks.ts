import { createHmac, timingSafeEqual } from "node:crypto";

const DEFAULT_TOLERANCE_SECONDS = 300;
const BASE64_PATTERN =
  /^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/;
const INTEGER_SECONDS_PATTERN = /^\d+$/;
const REQUIRED_ENVELOPE_STRINGS = [
  "id",
  "cursor",
  "type",
  "organizationId",
  "podId",
  "occurredAt",
] as const;

export type WebhookHeaders =
  | Headers
  | Record<string, string | string[] | undefined>;

export interface VerifyWebhookSignatureInput {
  payload: string | Uint8Array | Buffer;
  headers: WebhookHeaders;
  secret: string;
  toleranceSeconds?: number;
  nowSeconds?: number;
}

export interface WebhookEventEnvelope {
  id: string;
  cursor: string;
  type: string;
  organizationId: string;
  podId: string;
  occurredAt: string;
  data: Record<string, unknown>;
  [key: string]: unknown;
}

export type WebhookSignatureErrorCode =
  | "missing_header"
  | "invalid_timestamp"
  | "timestamp_out_of_tolerance"
  | "invalid_secret"
  | "invalid_signature"
  | "invalid_payload";

export class WebhookSignatureError extends Error {
  constructor(
    readonly code: WebhookSignatureErrorCode,
    message: string,
  ) {
    super(message);
    this.name = "WebhookSignatureError";
  }
}

export function verifyWebhookSignature(
  input: VerifyWebhookSignatureInput,
): boolean {
  const { toleranceSeconds, nowSeconds } = validateTiming(input);
  const { id, timestamp, signatureHeader } = extractWebhookHeaders(
    input.headers,
  );
  verifyTimestamp(timestamp, nowSeconds, toleranceSeconds);

  const keyBytes = decodeSecret(input.secret);
  const expected = computeExpectedDigest(
    keyBytes,
    id,
    timestamp,
    input.payload,
  );
  if (!hasMatchingV1Signature(signatureHeader, expected)) {
    throw new WebhookSignatureError(
      "invalid_signature",
      "No matching v1 webhook signature found",
    );
  }
  return true;
}

export function parseWebhookEvent(
  input: VerifyWebhookSignatureInput,
): WebhookEventEnvelope {
  verifyWebhookSignature(input);
  const text =
    typeof input.payload === "string"
      ? input.payload
      : toPayloadBytes(input.payload).toString("utf8");
  let parsed: unknown;
  try {
    parsed = JSON.parse(text);
  } catch {
    throw new WebhookSignatureError(
      "invalid_payload",
      "Webhook payload is not valid JSON",
    );
  }
  return validateEnvelope(parsed);
}

function validateEnvelope(parsed: unknown): WebhookEventEnvelope {
  if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) {
    throw new WebhookSignatureError(
      "invalid_payload",
      "Webhook payload must be a JSON object",
    );
  }
  const record = parsed as Record<string, unknown>;
  for (const field of REQUIRED_ENVELOPE_STRINGS) {
    if (typeof record[field] !== "string" || record[field].length === 0) {
      throw new WebhookSignatureError(
        "invalid_payload",
        `Webhook payload is missing required string field "${field}"`,
      );
    }
  }
  if (
    !record.data ||
    typeof record.data !== "object" ||
    Array.isArray(record.data)
  ) {
    throw new WebhookSignatureError(
      "invalid_payload",
      'Webhook payload is missing required object field "data"',
    );
  }
  return record as WebhookEventEnvelope;
}

function validateTiming(input: VerifyWebhookSignatureInput): {
  toleranceSeconds: number;
  nowSeconds: number;
} {
  const toleranceSeconds = input.toleranceSeconds ?? DEFAULT_TOLERANCE_SECONDS;
  if (!Number.isFinite(toleranceSeconds) || toleranceSeconds < 0) {
    throw new WebhookSignatureError(
      "invalid_timestamp",
      "toleranceSeconds must be a non-negative finite number",
    );
  }
  const nowSeconds = input.nowSeconds ?? Math.floor(Date.now() / 1000);
  if (!Number.isFinite(nowSeconds)) {
    throw new WebhookSignatureError(
      "invalid_timestamp",
      "nowSeconds must be a finite number",
    );
  }
  return { toleranceSeconds, nowSeconds };
}

function extractWebhookHeaders(headers: WebhookHeaders): {
  id: string;
  timestamp: string;
  signatureHeader: string;
} {
  const id = pickHeader(headers, "svix-id", "webhook-id");
  const timestamp = pickHeader(headers, "svix-timestamp", "webhook-timestamp");
  const signatureHeader = pickHeader(
    headers,
    "svix-signature",
    "webhook-signature",
  );
  if (!id || !timestamp || !signatureHeader) {
    throw new WebhookSignatureError(
      "missing_header",
      "Missing required webhook signature headers",
    );
  }
  return { id, timestamp, signatureHeader };
}

function pickHeader(
  headers: WebhookHeaders,
  primary: string,
  fallback: string,
): string | undefined {
  const first = readHeader(headers, primary)?.trim();
  if (first) return first;
  const second = readHeader(headers, fallback)?.trim();
  if (second) return second;
  return undefined;
}

function isHeadersInstance(headers: WebhookHeaders): headers is Headers {
  return typeof (headers as Headers).get === "function";
}

function readHeader(headers: WebhookHeaders, name: string): string | undefined {
  if (isHeadersInstance(headers)) {
    return headers.get(name) ?? undefined;
  }
  const target = name.toLowerCase();
  for (const [key, value] of Object.entries(headers)) {
    if (key.toLowerCase() !== target) continue;
    return normalizeHeaderValue(value);
  }
  return undefined;
}

function normalizeHeaderValue(
  value: string | string[] | undefined,
): string | undefined {
  if (typeof value === "string") return value;
  if (Array.isArray(value)) return value.join(" ");
  return undefined;
}

function verifyTimestamp(
  timestamp: string,
  nowSeconds: number,
  toleranceSeconds: number,
): void {
  if (!INTEGER_SECONDS_PATTERN.test(timestamp)) {
    throw new WebhookSignatureError(
      "invalid_timestamp",
      "Webhook timestamp must be integer Unix seconds",
    );
  }
  const parsed = Number.parseInt(timestamp, 10);
  if (!Number.isSafeInteger(parsed)) {
    throw new WebhookSignatureError(
      "invalid_timestamp",
      "Webhook timestamp exceeds safe integer bounds",
    );
  }
  if (Math.abs(nowSeconds - parsed) > toleranceSeconds) {
    throw new WebhookSignatureError(
      "timestamp_out_of_tolerance",
      "Webhook timestamp is outside the allowed tolerance window",
    );
  }
}

function decodeSecret(secret: string): Buffer {
  const raw = secret.startsWith("whsec_")
    ? secret.slice("whsec_".length)
    : secret;
  const decoded = decodeBase64Strict(raw);
  if (!decoded) {
    throw new WebhookSignatureError(
      "invalid_secret",
      "Webhook secret must be valid non-empty base64",
    );
  }
  return decoded;
}

function decodeBase64Strict(value: string): Buffer | null {
  if (value.length === 0 || !BASE64_PATTERN.test(value)) return null;
  const decoded = Buffer.from(value, "base64");
  if (decoded.length === 0 || decoded.toString("base64") !== value) {
    return null;
  }
  return decoded;
}

function computeExpectedDigest(
  keyBytes: Buffer,
  id: string,
  timestamp: string,
  payload: string | Uint8Array | Buffer,
): Buffer {
  return createHmac("sha256", keyBytes)
    .update(Buffer.from(`${id}.${timestamp}.`, "utf8"))
    .update(toPayloadBytes(payload))
    .digest();
}

function toPayloadBytes(payload: string | Uint8Array | Buffer): Buffer {
  if (typeof payload === "string") return Buffer.from(payload, "utf8");
  return Buffer.from(payload.buffer, payload.byteOffset, payload.byteLength);
}

function hasMatchingV1Signature(
  signatureHeader: string,
  expected: Buffer,
): boolean {
  let matched = false;
  for (const token of signatureHeader.trim().split(/\s+/)) {
    if (!token.startsWith("v1,")) continue;
    const candidate = decodeBase64Strict(token.slice(3));
    if (!candidate || candidate.length !== expected.length) continue;
    if (timingSafeEqual(candidate, expected)) {
      matched = true;
    }
  }
  return matched;
}
