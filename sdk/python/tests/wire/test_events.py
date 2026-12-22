import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_events_create_ticket() -> None:
    """Test createTicket endpoint with WireMock"""
    test_id = "events.create_ticket.0"
    client = get_client(test_id)
    client.events.create_ticket(
        pod_id="podId",
    )
    verify_request_count(test_id, "POST", "/v1/events/tickets", None, 1)


def test_events_create_ticket_throws_bad_request_error() -> None:
    """Test createTicket endpoint error response (BadRequestError) with WireMock"""
    test_id = "events.create_ticket.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.events.create_ticket(
            pod_id="podId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/events/tickets", None, 1)


def test_events_create_ticket_throws_unauthorized_error() -> None:
    """Test createTicket endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "events.create_ticket.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.events.create_ticket(
            pod_id="podId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/events/tickets", None, 1)


def test_events_create_ticket_throws_forbidden_error() -> None:
    """Test createTicket endpoint error response (ForbiddenError) with WireMock"""
    test_id = "events.create_ticket.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.events.create_ticket(
            pod_id="podId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/events/tickets", None, 1)


def test_events_create_ticket_throws_too_many_requests_error() -> None:
    """Test createTicket endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "events.create_ticket.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.events.create_ticket(
            pod_id="podId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/events/tickets", None, 1)


def test_events_create_ticket_throws_internal_server_error() -> None:
    """Test createTicket endpoint error response (InternalServerError) with WireMock"""
    test_id = "events.create_ticket.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.events.create_ticket(
            pod_id="podId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/events/tickets", None, 1)
