from __future__ import annotations

import math
import re
from typing import Any, Mapping, Sequence

from .types import ValidationIssue, ValidationResult

_DANGEROUS_KEYS = frozenset({"__proto__", "constructor", "prototype"})

_BEARER_BASIC_TOKEN_RE = re.compile(
    r"\b(Bearer|Basic|Token)\s+[A-Za-z0-9._~+/=-]{4,}",
    re.IGNORECASE,
)
_QUOTED_HEADER_RE = re.compile(
    r"""(["']?(?:authorization|x-api-key|remoteAuthorization|remote_authorization|apiKey|api_key)["']?\s*[:=]\s*)(["'])[^"']+\2""",
    re.IGNORECASE,
)
_UNQUOTED_AUTH_RE = re.compile(
    r"""\b((?:authorization|remoteAuthorization|remote_authorization)\s*[:=]\s*)(?:[A-Za-z][A-Za-z0-9._-]*\s+)?[^\s,"'}\]\\;]+""",
    re.IGNORECASE,
)
_UNQUOTED_KEY_RE = re.compile(
    r"""\b((?:x-api-key|apiKey|api_key)\s*[:=]\s*)[^\s,"'}\]\\;]+""",
    re.IGNORECASE,
)
_AM_KEY_RE = re.compile(r"\bam_[A-Za-z0-9_-]{8,}\b")
_SK_KEY_RE = re.compile(r"\bsk[-_][A-Za-z0-9_-]{8,}\b")
_WHSEC_RE = re.compile(r"\bwhsec_[A-Za-z0-9_-]{8,}\b")


def _describe_type(value: Any) -> str:
    if value is None:
        return "null"
    if isinstance(value, bool):
        return "boolean"
    if isinstance(value, int):
        return "integer"
    if isinstance(value, float):
        return "number"
    if isinstance(value, str):
        return "string"
    if isinstance(value, list):
        return "array"
    if isinstance(value, dict):
        return "object"
    return type(value).__name__


def _matches_type(value: Any, expected: str) -> bool:
    if expected == "string":
        return isinstance(value, str)
    if expected == "number":
        return isinstance(value, (int, float)) and not isinstance(value, bool) and math.isfinite(value)
    if expected == "integer":
        return isinstance(value, int) and not isinstance(value, bool)
    if expected == "boolean":
        return isinstance(value, bool)
    if expected == "array":
        return isinstance(value, list)
    if expected == "object":
        return isinstance(value, dict)
    if expected == "null":
        return value is None
    return False


def _enum_contains(enum_values: Sequence[Any], value: Any) -> bool:
    for candidate in enum_values:
        if isinstance(candidate, bool) != isinstance(value, bool):
            continue
        if candidate == value:
            return True
    return False


def _validate_node(
    schema: Mapping[str, Any],
    value: Any,
    path: str,
    issues: list[ValidationIssue],
    strip_null_optionals: bool,
) -> Any:
    schema_type = schema.get("type")
    if schema_type is not None:
        allowed = [schema_type] if isinstance(schema_type, str) else list(schema_type)
        if not any(_matches_type(value, candidate) for candidate in allowed):
            issues.append(
                ValidationIssue(
                    path=path,
                    message=f"Expected {' | '.join(allowed)}, received {_describe_type(value)}",
                )
            )
            return value

    if "enum" in schema and not _enum_contains(schema["enum"], value):
        formatted = ", ".join(repr(v) for v in schema["enum"])
        issues.append(
            ValidationIssue(
                path=path,
                message=f"Value must be one of: {formatted}",
            )
        )
        return value

    if isinstance(value, str):
        min_length = schema.get("minLength")
        if min_length is not None and len(value) < min_length:
            issues.append(
                ValidationIssue(
                    path=path,
                    message=f"String length must be at least {min_length}",
                )
            )
        max_length = schema.get("maxLength")
        if max_length is not None and len(value) > max_length:
            issues.append(
                ValidationIssue(
                    path=path,
                    message=f"String length must be at most {max_length}",
                )
            )
        return value

    if isinstance(value, (int, float)) and not isinstance(value, bool):
        minimum = schema.get("minimum")
        if minimum is not None and value < minimum:
            issues.append(
                ValidationIssue(
                    path=path,
                    message=f"Number must be >= {minimum}",
                )
            )
        maximum = schema.get("maximum")
        if maximum is not None and value > maximum:
            issues.append(
                ValidationIssue(
                    path=path,
                    message=f"Number must be <= {maximum}",
                )
            )
        return value

    if isinstance(value, list):
        min_items = schema.get("minItems")
        if min_items is not None and len(value) < min_items:
            issues.append(
                ValidationIssue(
                    path=path,
                    message=f"Array must contain at least {min_items} item(s)",
                )
            )
        max_items = schema.get("maxItems")
        if max_items is not None and len(value) > max_items:
            issues.append(
                ValidationIssue(
                    path=path,
                    message=f"Array must contain at most {max_items} item(s)",
                )
            )
        item_schema = schema.get("items")
        if isinstance(item_schema, Mapping):
            return [
                _validate_node(
                    item_schema,
                    item,
                    f"{path}[{idx}]",
                    issues,
                    strip_null_optionals,
                )
                for idx, item in enumerate(value)
            ]
        return list(value)

    if isinstance(value, dict):
        required_set = set(schema.get("required") or ())
        props: Mapping[str, Any] = schema.get("properties") or {}
        additional = schema.get("additionalProperties", True)
        normalized: dict[str, Any] = {}

        for key, raw_child in value.items():
            if not isinstance(key, str):
                issues.append(
                    ValidationIssue(
                        path=path,
                        message=f"Object key must be a string, received {_describe_type(key)}",
                    )
                )
                continue

            child_path = f"{path}.{key}" if path else key
            if key in _DANGEROUS_KEYS:
                issues.append(
                    ValidationIssue(
                        path=child_path,
                        message=f'Property "{key}" is not allowed',
                    )
                )
                continue

            if strip_null_optionals and raw_child is None and key not in required_set:
                if key in props:
                    continue

            if key in props:
                normalized[key] = _validate_node(
                    props[key],
                    raw_child,
                    child_path,
                    issues,
                    strip_null_optionals,
                )
            elif additional is False:
                issues.append(
                    ValidationIssue(
                        path=child_path,
                        message=f'Unknown property "{key}" is not allowed',
                    )
                )
            elif isinstance(additional, Mapping):
                normalized[key] = _validate_node(
                    additional,
                    raw_child,
                    child_path,
                    issues,
                    strip_null_optionals,
                )
            else:
                normalized[key] = raw_child

        for req_key in schema.get("required") or ():
            if req_key not in normalized:
                req_path = f"{path}.{req_key}" if path else req_key
                issues.append(
                    ValidationIssue(
                        path=req_path,
                        message=f'Missing required property "{req_key}"',
                    )
                )

        return normalized

    return value


def validate_tool_arguments(
    schema: Mapping[str, Any],
    raw_args: Any = None,
    *,
    strip_null_optionals: bool = False,
) -> ValidationResult:
    """Strictly validate tool arguments against a JSON Schema 2020-12 object schema."""
    input_obj: Any = {} if raw_args is None else raw_args
    if not isinstance(input_obj, dict):
        return ValidationResult(
            valid=False,
            issues=(
                ValidationIssue(
                    path="",
                    message=f"Expected object, received {_describe_type(input_obj)}",
                ),
            ),
        )

    issues: list[ValidationIssue] = []
    normalized = _validate_node(schema, input_obj, "", issues, strip_null_optionals)
    if issues:
        return ValidationResult(valid=False, issues=tuple(issues))
    return ValidationResult(valid=True, value=normalized)


def redact_secrets(text: str, extra_secrets: Sequence[str] | None = None) -> str:
    """Redact API keys, auth headers, Bearer/Basic/Token credentials, and explicit secrets."""
    output = text

    if extra_secrets:
        unique = sorted(
            {secret.strip() for secret in extra_secrets if secret and secret.strip()},
            key=len,
            reverse=True,
        )
        for secret in unique:
            output = output.replace(secret, "[REDACTED]")

    output = _BEARER_BASIC_TOKEN_RE.sub(r"\1 [REDACTED]", output)
    output = _QUOTED_HEADER_RE.sub(r"\1\2[REDACTED]\2", output)
    output = _UNQUOTED_AUTH_RE.sub(r"\1[REDACTED]", output)
    output = _UNQUOTED_KEY_RE.sub(r"\1[REDACTED]", output)
    output = _AM_KEY_RE.sub("[REDACTED_API_KEY]", output)
    output = _SK_KEY_RE.sub("[REDACTED_API_KEY]", output)
    output = _WHSEC_RE.sub("[REDACTED_SECRET]", output)
    return output
