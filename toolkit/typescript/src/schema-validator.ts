import type {
  JsonSchemaObject,
  JsonSchemaProperty,
  JsonSchemaType,
  ValidateArgumentsOptions,
  ValidationIssue,
  ValidationResult,
} from "./types.js";

const DANGEROUS_KEYS = new Set(["__proto__", "constructor", "prototype"]);

function isPlainObject(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null && !Array.isArray(value);
}

function setSafeProperty(target: Record<string, unknown>, key: string, value: unknown): void {
  Object.defineProperty(target, key, {
    value,
    enumerable: true,
    writable: true,
    configurable: true,
  });
}

function escapeRegExp(value: string): string {
  return value.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
}

function matchesType(value: unknown, expected: JsonSchemaType): boolean {
  switch (expected) {
    case "string":
      return typeof value === "string";
    case "number":
      return typeof value === "number" && Number.isFinite(value);
    case "integer":
      return typeof value === "number" && Number.isInteger(value);
    case "boolean":
      return typeof value === "boolean";
    case "array":
      return Array.isArray(value);
    case "object":
      return isPlainObject(value);
    case "null":
      return value === null;
  }
}

function describeType(value: unknown): string {
  if (value === null) return "null";
  if (Array.isArray(value)) return "array";
  return typeof value;
}

function validateNode(
  schema: JsonSchemaProperty,
  value: unknown,
  path: string,
  issues: ValidationIssue[],
  stripNullOptionals: boolean,
): unknown {
  if (schema.type !== undefined) {
    const allowed: readonly JsonSchemaType[] = Array.isArray(schema.type)
      ? schema.type
      : [schema.type];
    if (!allowed.some((candidate) => matchesType(value, candidate))) {
      issues.push({
        path,
        message: `Expected ${allowed.join(" | ")}, received ${describeType(value)}`,
      });
      return value;
    }
  }

  if (schema.enum !== undefined && !schema.enum.includes(value as never)) {
    issues.push({
      path,
      message: `Value must be one of: ${schema.enum.map((v) => JSON.stringify(v)).join(", ")}`,
    });
    return value;
  }

  if (typeof value === "string") {
    if (schema.minLength !== undefined && value.length < schema.minLength) {
      issues.push({
        path,
        message: `String length must be at least ${schema.minLength}`,
      });
    }
    if (schema.maxLength !== undefined && value.length > schema.maxLength) {
      issues.push({
        path,
        message: `String length must be at most ${schema.maxLength}`,
      });
    }
    return value;
  }

  if (typeof value === "number") {
    if (schema.minimum !== undefined && value < schema.minimum) {
      issues.push({
        path,
        message: `Number must be >= ${schema.minimum}`,
      });
    }
    if (schema.maximum !== undefined && value > schema.maximum) {
      issues.push({
        path,
        message: `Number must be <= ${schema.maximum}`,
      });
    }
    return value;
  }

  if (Array.isArray(value)) {
    if (schema.minItems !== undefined && value.length < schema.minItems) {
      issues.push({
        path,
        message: `Array must contain at least ${schema.minItems} item(s)`,
      });
    }
    if (schema.maxItems !== undefined && value.length > schema.maxItems) {
      issues.push({
        path,
        message: `Array must contain at most ${schema.maxItems} item(s)`,
      });
    }
    if (schema.items !== undefined) {
      const itemSchema = schema.items;
      return value.map((item, idx) =>
        validateNode(itemSchema, item, `${path}[${idx}]`, issues, stripNullOptionals),
      );
    }
    return [...value];
  }

  if (isPlainObject(value)) {
    const requiredSet = new Set(schema.required ?? []);
    const props = schema.properties ?? {};
    const normalized: Record<string, unknown> = {};

    for (const [key, rawChild] of Object.entries(value)) {
      if (rawChild === undefined) {
        continue;
      }

      const childPath = path ? `${path}.${key}` : key;
      if (DANGEROUS_KEYS.has(key)) {
        issues.push({
          path: childPath,
          message: `Property "${key}" is not allowed`,
        });
        continue;
      }

      if (stripNullOptionals && rawChild === null && !requiredSet.has(key)) {
        if (Object.prototype.hasOwnProperty.call(props, key)) {
          continue;
        }
      }

      if (Object.prototype.hasOwnProperty.call(props, key)) {
        setSafeProperty(
          normalized,
          key,
          validateNode(props[key], rawChild, childPath, issues, stripNullOptionals),
        );
      } else if (schema.additionalProperties === false) {
        issues.push({
          path: childPath,
          message: `Unknown property "${key}" is not allowed`,
        });
      } else if (
        typeof schema.additionalProperties === "object" &&
        schema.additionalProperties !== null
      ) {
        setSafeProperty(
          normalized,
          key,
          validateNode(
            schema.additionalProperties,
            rawChild,
            childPath,
            issues,
            stripNullOptionals,
          ),
        );
      } else {
        setSafeProperty(normalized, key, rawChild);
      }
    }

    for (const reqKey of requiredSet) {
      if (!Object.prototype.hasOwnProperty.call(normalized, reqKey)) {
        const reqPath = path ? `${path}.${reqKey}` : reqKey;
        issues.push({
          path: reqPath,
          message: `Missing required property "${reqKey}"`,
        });
      }
    }

    return normalized;
  }

  return value;
}

/**
 * Strictly validates tool arguments against a JSON Schema 2020-12 object schema.
 *
 * When `options.stripNullOptionals` is true (used by strict-mode framework adapters
 * that mark optional properties nullable), `null` values on non-required properties
 * are stripped cleanly before type checking. By default (`false`), `null` values on
 * non-nullable properties are rejected.
 */
export function validateToolArguments(
  schema: JsonSchemaObject,
  rawArgs: unknown,
  options: ValidateArgumentsOptions = {},
): ValidationResult {
  const input = rawArgs === undefined ? {} : rawArgs;
  if (!isPlainObject(input)) {
    return {
      valid: false,
      issues: [{ path: "", message: `Expected object, received ${describeType(input)}` }],
    };
  }

  const issues: ValidationIssue[] = [];
  const normalized = validateNode(
    schema,
    input,
    "",
    issues,
    options.stripNullOptionals === true,
  ) as Record<string, unknown>;

  if (issues.length > 0) {
    return { valid: false, issues };
  }
  return { valid: true, value: normalized };
}

/**
 * Redacts API keys, Bearer/Basic/Token credentials, Authorization headers,
 * x-api-key values, webhook signing secrets, and any caller-supplied literal secrets
 * before returning error text to an agent or log sink.
 */
export function redactSecrets(input: string, extraSecrets?: readonly string[]): string {
  let output = input;

  if (extraSecrets && extraSecrets.length > 0) {
    const uniqueSecrets = Array.from(
      new Set(extraSecrets.map((s) => s.trim()).filter((s) => s.length > 0)),
    ).sort((a, b) => b.length - a.length);
    for (const secret of uniqueSecrets) {
      output = output.replace(new RegExp(escapeRegExp(secret), "g"), "[REDACTED]");
    }
  }

  return output
    .replace(/\b(Bearer|Basic|Token)\s+[A-Za-z0-9._~+/=-]{4,}/gi, "$1 [REDACTED]")
    .replace(
      /(['"]?(?:authorization|x-api-key|remoteAuthorization|remote_authorization|apiKey|api_key)['"]?\s*[:=]\s*)(["'])[^"']+\2/gi,
      "$1$2[REDACTED]$2",
    )
    .replace(
      /\b((?:authorization|remoteAuthorization|remote_authorization)\s*[:=]\s*)(?:[A-Za-z][A-Za-z0-9._-]*\s+)?[^\s,"'}\]\\;]+/gi,
      "$1[REDACTED]",
    )
    .replace(
      /\b((?:x-api-key|apiKey|api_key)\s*[:=]\s*)[^\s,"'}\]\\;]+/gi,
      "$1[REDACTED]",
    )
    .replace(/\bam_[A-Za-z0-9_-]{8,}\b/g, "[REDACTED_API_KEY]")
    .replace(/\bsk[-_][A-Za-z0-9_-]{8,}\b/g, "[REDACTED_API_KEY]")
    .replace(/\bwhsec_[A-Za-z0-9_-]{8,}\b/g, "[REDACTED_SECRET]");
}
