import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_peers_resolve() -> None:
    """Test resolve endpoint with WireMock"""
    test_id = "peers.resolve.0"
    client = get_client(test_id)
    client.peers.resolve()
    verify_request_count(test_id, "GET", "/v1/peers/resolve", None, 1)


def test_peers_resolve_throws_bad_request_error() -> None:
    """Test resolve endpoint error response (BadRequestError) with WireMock"""
    test_id = "peers.resolve.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.peers.resolve()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/peers/resolve", None, 1)


def test_peers_resolve_throws_unauthorized_error() -> None:
    """Test resolve endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "peers.resolve.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.peers.resolve()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/peers/resolve", None, 1)


def test_peers_resolve_throws_forbidden_error() -> None:
    """Test resolve endpoint error response (ForbiddenError) with WireMock"""
    test_id = "peers.resolve.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.peers.resolve()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/peers/resolve", None, 1)


def test_peers_resolve_throws_too_many_requests_error() -> None:
    """Test resolve endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "peers.resolve.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.peers.resolve()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/peers/resolve", None, 1)


def test_peers_resolve_throws_internal_server_error() -> None:
    """Test resolve endpoint error response (InternalServerError) with WireMock"""
    test_id = "peers.resolve.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.peers.resolve()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/peers/resolve", None, 1)
