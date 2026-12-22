import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_drafts_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "drafts.list_.0"
    client = get_client(test_id)
    client.drafts.list(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "drafts.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.drafts.list(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "drafts.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.drafts.list(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "drafts.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.drafts.list(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "drafts.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.drafts.list(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "drafts.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.drafts.list(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "drafts.create.0"
    client = get_client(test_id)
    client.drafts.create(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "drafts.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.drafts.create(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "drafts.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.drafts.create(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "drafts.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.drafts.create(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "drafts.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.drafts.create(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "drafts.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.drafts.create(
            inbox_id="inboxId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts", None, 1)


def test_drafts_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "drafts.get.0"
    client = get_client(test_id)
    client.drafts.get(
        inbox_id="inboxId",
        draft_id="draftId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "drafts.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.drafts.get(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "drafts.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.drafts.get(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "drafts.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.drafts.get(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "drafts.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.drafts.get(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "drafts.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.drafts.get(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "drafts.delete.0"
    client = get_client(test_id)
    client.drafts.delete(
        inbox_id="inboxId",
        draft_id="draftId",
    )
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "drafts.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.drafts.delete(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "drafts.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.drafts.delete(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "drafts.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.drafts.delete(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "drafts.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.drafts.delete(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "drafts.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.drafts.delete(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_update() -> None:
    """Test update endpoint with WireMock"""
    test_id = "drafts.update.0"
    client = get_client(test_id)
    client.drafts.update(
        inbox_id="inboxId",
        draft_id="draftId",
    )
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_update_throws_bad_request_error() -> None:
    """Test update endpoint error response (BadRequestError) with WireMock"""
    test_id = "drafts.update.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.drafts.update(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_update_throws_unauthorized_error() -> None:
    """Test update endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "drafts.update.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.drafts.update(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_update_throws_forbidden_error() -> None:
    """Test update endpoint error response (ForbiddenError) with WireMock"""
    test_id = "drafts.update.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.drafts.update(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_update_throws_too_many_requests_error() -> None:
    """Test update endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "drafts.update.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.drafts.update(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_update_throws_internal_server_error() -> None:
    """Test update endpoint error response (InternalServerError) with WireMock"""
    test_id = "drafts.update.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.drafts.update(
            inbox_id="inboxId",
            draft_id="draftId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/drafts/draftId", None, 1)


def test_drafts_send() -> None:
    """Test send endpoint with WireMock"""
    test_id = "drafts.send.0"
    client = get_client(test_id)
    client.drafts.send(
        inbox_id="inboxId",
        draft_id="draftId",
        idempotency_key="Idempotency-Key",
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts/draftId/send", None, 1)


def test_drafts_send_throws_bad_request_error() -> None:
    """Test send endpoint error response (BadRequestError) with WireMock"""
    test_id = "drafts.send.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.drafts.send(
            inbox_id="inboxId",
            draft_id="draftId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts/draftId/send", None, 1)


def test_drafts_send_throws_unauthorized_error() -> None:
    """Test send endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "drafts.send.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.drafts.send(
            inbox_id="inboxId",
            draft_id="draftId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts/draftId/send", None, 1)


def test_drafts_send_throws_forbidden_error() -> None:
    """Test send endpoint error response (ForbiddenError) with WireMock"""
    test_id = "drafts.send.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.drafts.send(
            inbox_id="inboxId",
            draft_id="draftId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts/draftId/send", None, 1)


def test_drafts_send_throws_too_many_requests_error() -> None:
    """Test send endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "drafts.send.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.drafts.send(
            inbox_id="inboxId",
            draft_id="draftId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts/draftId/send", None, 1)


def test_drafts_send_throws_internal_server_error() -> None:
    """Test send endpoint error response (InternalServerError) with WireMock"""
    test_id = "drafts.send.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.drafts.send(
            inbox_id="inboxId",
            draft_id="draftId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/drafts/draftId/send", None, 1)
