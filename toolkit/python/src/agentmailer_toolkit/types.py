from __future__ import annotations

import dataclasses
import datetime as dt
import json
from dataclasses import dataclass, field
from typing import Any, Callable, Literal, Mapping, Sequence

ToolkitPreset = Literal["read-only", "draft-first", "email", "a2a", "full"]
ToolSafetyTier = Literal["read", "private_write", "external_write"]
ToolErrorCode = Literal[
    "tool_not_allowed",
    "invalid_arguments",
    "inbox_scope_violation",
    "approval_denied",
    "sdk_error",
]


@dataclass(frozen=True)
class ToolkitTool:
    name: str
    description: str
    safety_tier: ToolSafetyTier
    presets: tuple[ToolkitPreset, ...]
    input_schema: dict[str, Any]

    def to_manifest_dict(self) -> dict[str, Any]:
        return {
            "name": self.name,
            "description": self.description,
            "safetyTier": self.safety_tier,
            "presets": list(self.presets),
            "inputSchema": self.input_schema,
        }


@dataclass(frozen=True)
class ValidationIssue:
    path: str
    message: str

    def to_dict(self) -> dict[str, str]:
        return {"path": self.path, "message": self.message}


@dataclass(frozen=True)
class ValidationResult:
    valid: bool
    value: dict[str, Any] | None = None
    issues: tuple[ValidationIssue, ...] = ()


@dataclass(frozen=True)
class ApprovalDecision:
    approved: bool
    reason: str | None = None


@dataclass(frozen=True)
class ExternalWriteApprovalRequest:
    tool_name: str
    safety_tier: Literal["external_write"]
    arguments: Mapping[str, Any]


@dataclass(frozen=True)
class ToolExecutionError:
    code: ToolErrorCode
    message: str
    status_code: int | None = None
    details: tuple[ValidationIssue, ...] | None = None

    def to_dict(self) -> dict[str, Any]:
        payload: dict[str, Any] = {
            "code": self.code,
            "message": self.message,
        }
        if self.status_code is not None:
            payload["statusCode"] = self.status_code
        if self.details:
            payload["details"] = [issue.to_dict() for issue in self.details]
        return payload


@dataclass(frozen=True)
class ToolExecutionResult:
    ok: bool
    tool: str
    data: Any = None
    error: ToolExecutionError | None = None

    def to_dict(self) -> dict[str, Any]:
        if self.ok:
            return {
                "ok": True,
                "tool": self.tool,
                "data": self.data,
            }
        return {
            "ok": False,
            "tool": self.tool,
            "error": self.error.to_dict() if self.error is not None else {
                "code": "sdk_error",
                "message": "Unknown error",
            },
        }


@dataclass
class ToolkitOptions:
    client: Any | None = None
    async_client: Any | None = None
    api_key: str | None = None
    base_url: str | None = None
    preset: ToolkitPreset = "read-only"
    include_tools: Sequence[str] | None = None
    exclude_tools: Sequence[str] | None = None
    default_inbox_id: str | None = None
    lock_inbox: bool = False
    default_pod_id: str | None = None
    caller_handle: str | None = None
    on_before_external_write: Callable[[ExternalWriteApprovalRequest], Any] | None = None


@dataclass(frozen=True)
class SdkCallSpec:
    resource: str
    method: str
    args: tuple[Any, ...] = field(default_factory=tuple)
    kwargs: dict[str, Any] = field(default_factory=dict)


def _json_default(obj: Any) -> Any:
    if hasattr(obj, "model_dump") and callable(obj.model_dump):
        try:
            return obj.model_dump(by_alias=True, exclude_none=True)
        except TypeError:
            return obj.model_dump()
    if hasattr(obj, "dict") and callable(obj.dict):
        try:
            return obj.dict(by_alias=True, exclude_none=True)
        except TypeError:
            return obj.dict()
    if dataclasses.is_dataclass(obj) and not isinstance(obj, type):
        return dataclasses.asdict(obj)
    if isinstance(obj, (dt.datetime, dt.date)):
        return obj.isoformat()
    if isinstance(obj, set):
        return list(obj)
    return str(obj)


def serialize_result(result: ToolExecutionResult) -> str:
    return json.dumps(result.to_dict(), default=_json_default)
