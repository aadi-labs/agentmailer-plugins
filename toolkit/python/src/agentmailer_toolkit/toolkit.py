from __future__ import annotations

import asyncio
import inspect
import os
from types import MappingProxyType
from typing import Any, Callable, Mapping, Sequence

from .definitions import (
    IDENTITY_SCOPED_TOOLS,
    OPTIONAL_INBOX_TOOLS,
    POD_SCOPED_TOOLS,
    REQUIRED_INBOX_TOOLS,
    THREAD_ONLY_MUTATION_TOOLS,
    TOOL_BY_NAME,
    TOOL_DEFINITIONS,
    TOOL_PRESETS,
)
from .handlers_a2a import A2A_HANDLERS, validate_cross_field_arguments
from .handlers_email import EMAIL_HANDLERS, InvalidHandlerArgumentsError, ToolCallBuilder
from .types import (
    ApprovalDecision,
    ExternalWriteApprovalRequest,
    SdkCallSpec,
    ToolExecutionError,
    ToolExecutionResult,
    ToolkitOptions,
    ToolkitPreset,
    ToolkitTool,
    ValidationIssue,
)
from .validator import redact_secrets, validate_tool_arguments

_ALL_HANDLERS: dict[str, ToolCallBuilder] = {
    **EMAIL_HANDLERS,
    **A2A_HANDLERS,
}


_SENSITIVE_ARG_KEYS = ("remoteAuthorization", "authCredentials", "token")


def _extract_call_secrets(
    base_secrets: Sequence[str],
    resolved_args: Mapping[str, Any],
) -> tuple[str, ...]:
    extra = list(base_secrets)
    for key in _SENSITIVE_ARG_KEYS:
        val = resolved_args.get(key)
        if isinstance(val, str) and val.strip() and val not in extra:
            extra.append(val)
    return tuple(extra)


def _extract_status_code(error: BaseException) -> int | None:
    for attr in ("status_code", "statusCode"):
        code = getattr(error, attr, None)
        if isinstance(code, int) and not isinstance(code, bool):
            return code
    return None


def _extract_error_message(error: BaseException, extra_secrets: Sequence[str]) -> str:
    msg = str(error)
    if msg:
        return redact_secrets(msg, extra_secrets)
    return "Unexpected AgentMailer SDK error"


def _get_field(obj: Any, *names: str) -> Any:
    if isinstance(obj, Mapping):
        for name in names:
            if name in obj:
                return obj[name]
        return None
    for name in names:
        if hasattr(obj, name):
            return getattr(obj, name)
    return None


def _verify_thread_response_ownership(
    response: Any,
    expected_inbox_id: str,
    expected_thread_id: str,
) -> bool:
    if response is None or isinstance(response, (str, bytes, int, float, bool, list, tuple)):
        return False

    top_inbox_id = _get_field(response, "inbox_id", "inboxId")
    if isinstance(top_inbox_id, str) and top_inbox_id != expected_inbox_id:
        return False

    thread = _get_field(response, "thread")
    if thread is not None:
        if isinstance(thread, (str, bytes, int, float, bool, list, tuple)):
            return False
        thread_inbox_id = _get_field(thread, "inbox_id", "inboxId")
        if isinstance(thread_inbox_id, str) and thread_inbox_id != expected_inbox_id:
            return False
        thread_id = _get_field(thread, "id")
        return isinstance(thread_id, str) and thread_id == expected_thread_id

    top_id = _get_field(response, "id")
    return isinstance(top_id, str) and top_id == expected_thread_id


def _parse_approval_decision(
    decision: Any,
    tool_name: str,
    secret_values: Sequence[str],
) -> ToolExecutionResult | None:
    """Return None if approved, or a denial ToolExecutionResult if rejected."""
    if isinstance(decision, ApprovalDecision):
        if decision.approved is True:
            return None
        reason = (
            redact_secrets(decision.reason, secret_values)
            if decision.reason
            else f'External write "{tool_name}" was denied by on_before_external_write.'
        )
        return ToolExecutionResult(
            ok=False,
            tool=tool_name,
            error=ToolExecutionError(code="approval_denied", message=reason),
        )

    if isinstance(decision, Mapping):
        approved = decision.get("approved")
        if approved is True:
            return None
        raw_reason = decision.get("reason")
        reason = (
            redact_secrets(str(raw_reason), secret_values)
            if isinstance(raw_reason, str) and raw_reason
            else f'External write "{tool_name}" was denied by on_before_external_write.'
        )
        return ToolExecutionResult(
            ok=False,
            tool=tool_name,
            error=ToolExecutionError(code="approval_denied", message=reason),
        )

    return ToolExecutionResult(
        ok=False,
        tool=tool_name,
        error=ToolExecutionError(
            code="approval_denied",
            message=(
                f'Approval hook for "{tool_name}" returned invalid decision type '
                f'"{type(decision).__name__}"; expected ApprovalDecision(approved=True).'
            ),
        ),
    )


class AgentMailerToolkit:
    """AgentMailer tool registry, validator, scope guard, and SDK executor (sync & async)."""

    def __init__(
        self,
        options: ToolkitOptions | None = None,
        *,
        client: Any | None = None,
        async_client: Any | None = None,
        api_key: str | None = None,
        base_url: str | None = None,
        preset: ToolkitPreset | None = None,
        include_tools: Sequence[str] | None = None,
        exclude_tools: Sequence[str] | None = None,
        default_inbox_id: str | None = None,
        lock_inbox: bool | None = None,
        default_pod_id: str | None = None,
        caller_handle: str | None = None,
        on_before_external_write: Callable[[ExternalWriteApprovalRequest], Any] | None = None,
    ) -> None:
        opts = options or ToolkitOptions()
        effective_client = client if client is not None else opts.client
        effective_async_client = async_client if async_client is not None else opts.async_client
        effective_api_key = api_key if api_key is not None else opts.api_key
        effective_base_url = base_url if base_url is not None else opts.base_url
        effective_preset = preset if preset is not None else opts.preset
        effective_include = include_tools if include_tools is not None else opts.include_tools
        effective_exclude = exclude_tools if exclude_tools is not None else opts.exclude_tools
        raw_inbox = default_inbox_id if default_inbox_id is not None else opts.default_inbox_id
        effective_lock = lock_inbox if lock_inbox is not None else opts.lock_inbox
        raw_pod = default_pod_id if default_pod_id is not None else opts.default_pod_id
        raw_handle = caller_handle if caller_handle is not None else opts.caller_handle
        effective_hook = (
            on_before_external_write
            if on_before_external_write is not None
            else opts.on_before_external_write
        )

        if effective_preset not in TOOL_PRESETS:
            raise ValueError(f"Unknown toolkit preset: {effective_preset!r}")

        clean_inbox_id = raw_inbox.strip() if isinstance(raw_inbox, str) and raw_inbox.strip() else None
        if effective_lock and not clean_inbox_id:
            raise ValueError("lock_inbox=True requires default_inbox_id to be configured")

        secrets: list[str] = []
        configured_key = (
            effective_api_key.strip()
            if isinstance(effective_api_key, str) and effective_api_key.strip()
            else None
        )
        if configured_key:
            secrets.append(configured_key)

        resolved_api_key = configured_key
        if effective_client is None and effective_async_client is None:
            env_key = os.environ.get("AGENTMAILER_API_KEY", "").strip() or None
            resolved_api_key = configured_key or env_key
            if not resolved_api_key:
                raise ValueError(
                    "AgentMailerToolkit requires client, async_client, api_key, or AGENTMAILER_API_KEY"
                )
            if resolved_api_key not in secrets:
                secrets.append(resolved_api_key)

        selected = set(TOOL_PRESETS[effective_preset])
        if effective_include:
            for name in effective_include:
                if name not in TOOL_BY_NAME:
                    raise ValueError(f"Unknown tool in include_tools: {name}")
                selected.add(name)
        if effective_exclude:
            for name in effective_exclude:
                selected.discard(name)

        self.preset: ToolkitPreset = effective_preset
        self.default_inbox_id: str | None = clean_inbox_id
        self.lock_inbox: bool = bool(effective_lock)
        self.default_pod_id: str | None = (
            raw_pod.strip() if isinstance(raw_pod, str) and raw_pod.strip() else None
        )
        self.caller_handle: str | None = (
            raw_handle.strip() if isinstance(raw_handle, str) and raw_handle.strip() else None
        )

        self._client: Any | None = effective_client
        self._async_client: Any | None = effective_async_client
        self._api_key: str | None = resolved_api_key
        self._base_url: str | None = (
            effective_base_url.strip()
            if isinstance(effective_base_url, str) and effective_base_url.strip()
            else None
        )
        self._on_before_external_write = effective_hook
        self._secret_values: tuple[str, ...] = tuple(secrets)
        self._enabled_tools: tuple[ToolkitTool, ...] = tuple(
            tool for tool in TOOL_DEFINITIONS if tool.name in selected
        )
        self._enabled_tool_map: dict[str, ToolkitTool] = {
            tool.name: tool for tool in self._enabled_tools
        }

    def get_tools(self) -> tuple[ToolkitTool, ...]:
        return self._enabled_tools

    def get_tool(self, name: str) -> ToolkitTool | None:
        return self._enabled_tool_map.get(name)

    def get_tool_names(self) -> list[str]:
        return [tool.name for tool in self._enabled_tools]

    def has_tool(self, name: str) -> bool:
        return name in self._enabled_tool_map

    def _get_sync_client(self) -> Any:
        if self._client is not None:
            return self._client
        if self._api_key:
            from agentmailer import AgentMailer

            kwargs: dict[str, Any] = {"api_key": self._api_key}
            if self._base_url:
                kwargs["base_url"] = self._base_url
            self._client = AgentMailer(**kwargs)
            return self._client
        raise RuntimeError(
            "Sync execute() requires a sync client or api_key; use await toolkit.aexecute(...) with async_client."
        )

    def _get_async_client_or_none(self) -> Any | None:
        if self._async_client is not None:
            return self._async_client
        if self._client is None and self._api_key:
            from agentmailer import AsyncAgentMailer

            kwargs: dict[str, Any] = {"api_key": self._api_key}
            if self._base_url:
                kwargs["base_url"] = self._base_url
            self._async_client = AsyncAgentMailer(**kwargs)
            return self._async_client
        return None

    def _prepare_steps_1_to_3_static(
        self,
        tool_name: str,
        raw_args: Any,
        *,
        strip_null_optionals: bool,
    ) -> tuple[ToolkitTool | None, dict[str, Any] | None, ToolExecutionResult | None]:
        # Step 1: Tool lookup
        tool = self._enabled_tool_map.get(tool_name)
        if tool is None:
            return (
                None,
                None,
                ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="tool_not_allowed",
                        message=(
                            f'Tool "{tool_name}" is not enabled in this toolkit configuration '
                            f"(preset: {self.preset})."
                        ),
                    ),
                ),
            )

        # Step 2: Strict schema + cross-field semantic validation (before approval hook)
        validation = validate_tool_arguments(
            tool.input_schema,
            raw_args,
            strip_null_optionals=strip_null_optionals,
        )
        if not validation.valid or validation.value is None:
            summary = "; ".join(
                f"{issue.path}: {issue.message}" if issue.path else issue.message
                for issue in validation.issues
            )
            return (
                None,
                None,
                ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="invalid_arguments",
                        message=f'Invalid arguments for "{tool_name}": {summary}',
                        details=validation.issues,
                    ),
                ),
            )

        cross_issues = validate_cross_field_arguments(tool_name, validation.value)
        if cross_issues:
            summary = "; ".join(
                f"{issue.path}: {issue.message}" if issue.path else issue.message
                for issue in cross_issues
            )
            return (
                None,
                None,
                ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="invalid_arguments",
                        message=f'Invalid arguments for "{tool_name}": {summary}',
                        details=cross_issues,
                    ),
                ),
            )

        resolved: dict[str, Any] = dict(validation.value)

        # Step 3a: Inbox, pod, and identity scope resolution
        if tool_name in REQUIRED_INBOX_TOOLS:
            provided_inbox = resolved.get("inboxId")
            if self.lock_inbox and self.default_inbox_id:
                if provided_inbox is not None and provided_inbox != self.default_inbox_id:
                    return (
                        None,
                        None,
                        ToolExecutionResult(
                            ok=False,
                            tool=tool_name,
                            error=ToolExecutionError(
                                code="inbox_scope_violation",
                                message=(
                                    f'Tool "{tool_name}" is locked to inbox "{self.default_inbox_id}" '
                                    f'and cannot target "{provided_inbox}".'
                                ),
                            ),
                        ),
                    )
                resolved["inboxId"] = self.default_inbox_id
            else:
                effective_inbox = provided_inbox or self.default_inbox_id
                if not effective_inbox:
                    return (
                        None,
                        None,
                        ToolExecutionResult(
                            ok=False,
                            tool=tool_name,
                            error=ToolExecutionError(
                                code="invalid_arguments",
                                message=(
                                    f'Tool "{tool_name}" requires "inboxId" '
                                    f"(or default_inbox_id on the toolkit)."
                                ),
                                details=(
                                    ValidationIssue(
                                        path="inboxId",
                                        message='Missing required property "inboxId"',
                                    ),
                                ),
                            ),
                        ),
                    )
                resolved["inboxId"] = effective_inbox

        elif tool_name in OPTIONAL_INBOX_TOOLS:
            if self.lock_inbox and self.default_inbox_id:
                provided_inbox = resolved.get("inboxId")
                if provided_inbox is not None and provided_inbox != self.default_inbox_id:
                    return (
                        None,
                        None,
                        ToolExecutionResult(
                            ok=False,
                            tool=tool_name,
                            error=ToolExecutionError(
                                code="inbox_scope_violation",
                                message=(
                                    f'Tool "{tool_name}" is locked to inbox "{self.default_inbox_id}" '
                                    f'and cannot target "{provided_inbox}".'
                                ),
                            ),
                        ),
                    )
                resolved["inboxId"] = self.default_inbox_id

        if tool_name in POD_SCOPED_TOOLS and "podId" not in resolved and self.default_pod_id:
            resolved["podId"] = self.default_pod_id

        if tool_name in IDENTITY_SCOPED_TOOLS and "callerHandle" not in resolved and self.caller_handle:
            resolved["callerHandle"] = self.caller_handle

        return tool, resolved, None

    def _build_call_spec(
        self,
        tool_name: str,
        resolved: Mapping[str, Any],
    ) -> tuple[SdkCallSpec | None, ToolExecutionResult | None]:
        builder = _ALL_HANDLERS.get(tool_name)
        if builder is None:
            return (
                None,
                ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="tool_not_allowed",
                        message=f'No handler registered for tool "{tool_name}".',
                    ),
                ),
            )
        try:
            return builder(resolved), None
        except InvalidHandlerArgumentsError as exc:
            sanitized = redact_secrets(exc.message, self._secret_values)
            return (
                None,
                ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="invalid_arguments",
                        message=sanitized,
                        details=(ValidationIssue(path=exc.path, message=sanitized),),
                    ),
                ),
            )

    def execute(
        self,
        tool_name: str,
        arguments: Any = None,
        *,
        strip_null_optionals: bool = False,
    ) -> ToolExecutionResult:
        """Synchronously validate, guard, approve, and execute a tool."""
        tool, resolved, early_error = self._prepare_steps_1_to_3_static(
            tool_name,
            arguments,
            strip_null_optionals=strip_null_optionals,
        )
        if early_error is not None or tool is None or resolved is None:
            assert early_error is not None
            return early_error

        try:
            client = self._get_sync_client()
        except Exception as exc:
            return ToolExecutionResult(
                ok=False,
                tool=tool_name,
                error=ToolExecutionError(
                    code="sdk_error",
                    message=_extract_error_message(exc, self._secret_values),
                ),
            )

        # Step 3b: Thread ownership verification for thread-ID-only mutations
        thread_arg_key = THREAD_ONLY_MUTATION_TOOLS.get(tool_name)
        if thread_arg_key and self.lock_inbox and self.default_inbox_id:
            thread_id = str(resolved[thread_arg_key])
            try:
                thread_response = client.threads.get(self.default_inbox_id, thread_id)
                owned = _verify_thread_response_ownership(
                    thread_response,
                    self.default_inbox_id,
                    thread_id,
                )
            except Exception:
                owned = False
            if not owned:
                return ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="inbox_scope_violation",
                        message=(
                            f'Thread "{thread_id}" does not belong to locked inbox '
                            f'"{self.default_inbox_id}".'
                        ),
                    ),
                )

        # Step 4: External-write approval hook (sync execute rejects async hooks!)
        call_secrets = _extract_call_secrets(self._secret_values, resolved)
        if tool.safety_tier == "external_write" and self._on_before_external_write is not None:
            hook = self._on_before_external_write
            if inspect.iscoroutinefunction(hook):
                return ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="approval_denied",
                        message=(
                            f'Async on_before_external_write hook cannot be executed in sync '
                            f'execute() for "{tool_name}"; use await toolkit.aexecute(...) instead.'
                        ),
                    ),
                )
            try:
                decision = hook(
                    ExternalWriteApprovalRequest(
                        tool_name=tool_name,
                        safety_tier="external_write",
                        arguments=MappingProxyType(dict(resolved)),
                    )
                )
            except Exception as exc:
                return ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="approval_denied",
                        message=(
                            f'Approval hook failed for "{tool_name}": '
                            f"{_extract_error_message(exc, call_secrets)}"
                        ),
                    ),
                )

            if inspect.isawaitable(decision):
                if inspect.iscoroutine(decision):
                    decision.close()
                return ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="approval_denied",
                        message=(
                            f'Async on_before_external_write hook returned an awaitable in sync '
                            f'execute() for "{tool_name}"; use await toolkit.aexecute(...) instead.'
                        ),
                    ),
                )

            denial = _parse_approval_decision(decision, tool_name, call_secrets)
            if denial is not None:
                return denial

        # Step 5: SDK execution & safe error normalization
        spec, spec_error = self._build_call_spec(tool_name, resolved)
        if spec_error is not None or spec is None:
            assert spec_error is not None
            return spec_error

        try:
            resource = getattr(client, spec.resource)
            fn = getattr(resource, spec.method)
            data = fn(*spec.args, **spec.kwargs)
            return ToolExecutionResult(ok=True, tool=tool_name, data=data)
        except Exception as exc:
            return ToolExecutionResult(
                ok=False,
                tool=tool_name,
                error=ToolExecutionError(
                    code="sdk_error",
                    message=_extract_error_message(exc, call_secrets),
                    status_code=_extract_status_code(exc),
                ),
            )

    async def aexecute(
        self,
        tool_name: str,
        arguments: Any = None,
        *,
        strip_null_optionals: bool = False,
    ) -> ToolExecutionResult:
        """Asynchronously validate, guard, approve, and execute a tool.

        Uses `async_client` natively when available, or delegates sync `client`
        calls through `asyncio.to_thread`. Supports both sync and async approval hooks.
        """
        tool, resolved, early_error = self._prepare_steps_1_to_3_static(
            tool_name,
            arguments,
            strip_null_optionals=strip_null_optionals,
        )
        if early_error is not None or tool is None or resolved is None:
            assert early_error is not None
            return early_error

        try:
            async_client = self._get_async_client_or_none()
            sync_client = None if async_client is not None else self._get_sync_client()
        except Exception as exc:
            return ToolExecutionResult(
                ok=False,
                tool=tool_name,
                error=ToolExecutionError(
                    code="sdk_error",
                    message=_extract_error_message(exc, self._secret_values),
                ),
            )

        # Step 3b: Thread ownership verification
        thread_arg_key = THREAD_ONLY_MUTATION_TOOLS.get(tool_name)
        if thread_arg_key and self.lock_inbox and self.default_inbox_id:
            thread_id = str(resolved[thread_arg_key])
            try:
                if async_client is not None:
                    thread_response = await async_client.threads.get(self.default_inbox_id, thread_id)
                else:
                    assert sync_client is not None
                    thread_response = await asyncio.to_thread(
                        sync_client.threads.get,
                        self.default_inbox_id,
                        thread_id,
                    )
                owned = _verify_thread_response_ownership(
                    thread_response,
                    self.default_inbox_id,
                    thread_id,
                )
            except Exception:
                owned = False
            if not owned:
                return ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="inbox_scope_violation",
                        message=(
                            f'Thread "{thread_id}" does not belong to locked inbox '
                            f'"{self.default_inbox_id}".'
                        ),
                    ),
                )

        # Step 4: External-write approval hook (supports sync AND async hooks)
        call_secrets = _extract_call_secrets(self._secret_values, resolved)
        if tool.safety_tier == "external_write" and self._on_before_external_write is not None:
            try:
                decision = self._on_before_external_write(
                    ExternalWriteApprovalRequest(
                        tool_name=tool_name,
                        safety_tier="external_write",
                        arguments=MappingProxyType(dict(resolved)),
                    )
                )
                if inspect.isawaitable(decision):
                    decision = await decision
            except Exception as exc:
                return ToolExecutionResult(
                    ok=False,
                    tool=tool_name,
                    error=ToolExecutionError(
                        code="approval_denied",
                        message=(
                            f'Approval hook failed for "{tool_name}": '
                            f"{_extract_error_message(exc, call_secrets)}"
                        ),
                    ),
                )

            denial = _parse_approval_decision(decision, tool_name, call_secrets)
            if denial is not None:
                return denial

        # Step 5: SDK execution & safe error normalization
        spec, spec_error = self._build_call_spec(tool_name, resolved)
        if spec_error is not None or spec is None:
            assert spec_error is not None
            return spec_error

        try:
            if async_client is not None:
                resource = getattr(async_client, spec.resource)
                fn = getattr(resource, spec.method)
                data = await fn(*spec.args, **spec.kwargs)
            else:
                assert sync_client is not None
                resource = getattr(sync_client, spec.resource)
                fn = getattr(resource, spec.method)
                data = await asyncio.to_thread(fn, *spec.args, **spec.kwargs)
            return ToolExecutionResult(ok=True, tool=tool_name, data=data)
        except Exception as exc:
            return ToolExecutionResult(
                ok=False,
                tool=tool_name,
                error=ToolExecutionError(
                    code="sdk_error",
                    message=_extract_error_message(exc, call_secrets),
                    status_code=_extract_status_code(exc),
                ),
            )
