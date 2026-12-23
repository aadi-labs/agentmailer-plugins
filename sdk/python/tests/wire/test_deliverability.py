import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_deliverability_summary() -> None:
    """Test summary endpoint with WireMock"""
    test_id = "deliverability.summary.0"
    client = get_client(test_id)
    client.deliverability.summary()
    verify_request_count(test_id, "GET", "/v1/deliverability", None, 1)


def test_deliverability_summary_throws_bad_request_error() -> None:
    """Test summary endpoint error response (BadRequestError) with WireMock"""
    test_id = "deliverability.summary.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.deliverability.summary()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/deliverability", None, 1)


def test_deliverability_summary_throws_unauthorized_error() -> None:
    """Test summary endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "deliverability.summary.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.deliverability.summary()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/deliverability", None, 1)


def test_deliverability_summary_throws_forbidden_error() -> None:
    """Test summary endpoint error response (ForbiddenError) with WireMock"""
    test_id = "deliverability.summary.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.deliverability.summary()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/deliverability", None, 1)


def test_deliverability_summary_throws_too_many_requests_error() -> None:
    """Test summary endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "deliverability.summary.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.deliverability.summary()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/deliverability", None, 1)


def test_deliverability_summary_throws_internal_server_error() -> None:
    """Test summary endpoint error response (InternalServerError) with WireMock"""
    test_id = "deliverability.summary.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.deliverability.summary()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/deliverability", None, 1)
