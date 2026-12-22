import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_agent_bootstrap() -> None:
    """Test bootstrap endpoint with WireMock"""
    test_id = "agent.bootstrap.0"
    client = get_client(test_id)
    client.agent.bootstrap(
        idempotency_key="Idempotency-Key",
    )
    verify_request_count(test_id, "POST", "/v1/agent/bootstrap", None, 1)


def test_agent_bootstrap_throws_bad_request_error() -> None:
    """Test bootstrap endpoint error response (BadRequestError) with WireMock"""
    test_id = "agent.bootstrap.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.agent.bootstrap(
            idempotency_key="idempotencyKey",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/bootstrap", None, 1)


def test_agent_bootstrap_throws_unauthorized_error() -> None:
    """Test bootstrap endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "agent.bootstrap.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.agent.bootstrap(
            idempotency_key="idempotencyKey",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/bootstrap", None, 1)


def test_agent_bootstrap_throws_forbidden_error() -> None:
    """Test bootstrap endpoint error response (ForbiddenError) with WireMock"""
    test_id = "agent.bootstrap.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.agent.bootstrap(
            idempotency_key="idempotencyKey",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/bootstrap", None, 1)


def test_agent_bootstrap_throws_too_many_requests_error() -> None:
    """Test bootstrap endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "agent.bootstrap.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.agent.bootstrap(
            idempotency_key="idempotencyKey",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/bootstrap", None, 1)


def test_agent_bootstrap_throws_internal_server_error() -> None:
    """Test bootstrap endpoint error response (InternalServerError) with WireMock"""
    test_id = "agent.bootstrap.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.agent.bootstrap(
            idempotency_key="idempotencyKey",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/bootstrap", None, 1)


def test_agent_sign_up() -> None:
    """Test signUp endpoint with WireMock"""
    test_id = "agent.sign_up.0"
    client = get_client(test_id)
    client.agent.sign_up(
        human_email="human_email",
        username="username",
    )
    verify_request_count(test_id, "POST", "/v1/agent/sign-up", None, 1)


def test_agent_sign_up_throws_bad_request_error() -> None:
    """Test signUp endpoint error response (BadRequestError) with WireMock"""
    test_id = "agent.sign_up.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.agent.sign_up(
            human_email="human_email",
            username="foo",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/sign-up", None, 1)


def test_agent_sign_up_throws_unauthorized_error() -> None:
    """Test signUp endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "agent.sign_up.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.agent.sign_up(
            human_email="human_email",
            username="foo",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/sign-up", None, 1)


def test_agent_sign_up_throws_forbidden_error() -> None:
    """Test signUp endpoint error response (ForbiddenError) with WireMock"""
    test_id = "agent.sign_up.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.agent.sign_up(
            human_email="human_email",
            username="foo",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/sign-up", None, 1)


def test_agent_sign_up_throws_too_many_requests_error() -> None:
    """Test signUp endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "agent.sign_up.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.agent.sign_up(
            human_email="human_email",
            username="foo",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/sign-up", None, 1)


def test_agent_sign_up_throws_internal_server_error() -> None:
    """Test signUp endpoint error response (InternalServerError) with WireMock"""
    test_id = "agent.sign_up.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.agent.sign_up(
            human_email="human_email",
            username="foo",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/agent/sign-up", None, 1)
