import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_messages_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "messages.list_.0"
    client = get_client(test_id)
    client.messages.list(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages", None, 1)


def test_messages_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages", None, 1)


def test_messages_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages", None, 1)


def test_messages_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages", None, 1)


def test_messages_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages", None, 1)


def test_messages_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages", None, 1)


def test_messages_send() -> None:
    """Test send endpoint with WireMock"""
    test_id = "messages.send.0"
    client = get_client(test_id)
    client.messages.send(
        inbox_id="inboxId",
        idempotency_key="Idempotency-Key",
        to=["to"],
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/send", None, 1)


def test_messages_send_throws_bad_request_error() -> None:
    """Test send endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.send.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.send(
            inbox_id="inboxId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/send", None, 1)


def test_messages_send_throws_unauthorized_error() -> None:
    """Test send endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.send.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.send(
            inbox_id="inboxId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/send", None, 1)


def test_messages_send_throws_forbidden_error() -> None:
    """Test send endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.send.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.send(
            inbox_id="inboxId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/send", None, 1)


def test_messages_send_throws_too_many_requests_error() -> None:
    """Test send endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.send.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.send(
            inbox_id="inboxId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/send", None, 1)


def test_messages_send_throws_internal_server_error() -> None:
    """Test send endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.send.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.send(
            inbox_id="inboxId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/send", None, 1)


def test_messages_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "messages.get.0"
    client = get_client(test_id)
    client.messages.get(
        inbox_id="inboxId",
        message_id="messageId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.get(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.get(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.get(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.get(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.get(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "messages.delete.0"
    client = get_client(test_id)
    client.messages.delete(
        inbox_id="inboxId",
        message_id="messageId",
    )
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.delete(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.delete(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.delete(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.delete(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.delete(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_update_state() -> None:
    """Test updateState endpoint with WireMock"""
    test_id = "messages.update_state.0"
    client = get_client(test_id)
    client.messages.update_state(
        inbox_id="inboxId",
        message_id="messageId",
    )
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_update_state_throws_bad_request_error() -> None:
    """Test updateState endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.update_state.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.update_state(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_update_state_throws_unauthorized_error() -> None:
    """Test updateState endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.update_state.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.update_state(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_update_state_throws_forbidden_error() -> None:
    """Test updateState endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.update_state.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.update_state(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_update_state_throws_too_many_requests_error() -> None:
    """Test updateState endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.update_state.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.update_state(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_update_state_throws_internal_server_error() -> None:
    """Test updateState endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.update_state.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.update_state(
            inbox_id="inboxId",
            message_id="messageId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/messages/messageId", None, 1)


def test_messages_reply() -> None:
    """Test reply endpoint with WireMock"""
    test_id = "messages.reply.0"
    client = get_client(test_id)
    client.messages.reply(
        inbox_id="inboxId",
        message_id="messageId",
        idempotency_key="Idempotency-Key",
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply", None, 1)


def test_messages_reply_throws_bad_request_error() -> None:
    """Test reply endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.reply.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.reply(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply", None, 1)


def test_messages_reply_throws_unauthorized_error() -> None:
    """Test reply endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.reply.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.reply(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply", None, 1)


def test_messages_reply_throws_forbidden_error() -> None:
    """Test reply endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.reply.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.reply(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply", None, 1)


def test_messages_reply_throws_too_many_requests_error() -> None:
    """Test reply endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.reply.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.reply(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply", None, 1)


def test_messages_reply_throws_internal_server_error() -> None:
    """Test reply endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.reply.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.reply(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply", None, 1)


def test_messages_reply_all() -> None:
    """Test replyAll endpoint with WireMock"""
    test_id = "messages.reply_all.0"
    client = get_client(test_id)
    client.messages.reply_all(
        inbox_id="inboxId",
        message_id="messageId",
        idempotency_key="Idempotency-Key",
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply-all", None, 1)


def test_messages_reply_all_throws_bad_request_error() -> None:
    """Test replyAll endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.reply_all.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.reply_all(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply-all", None, 1)


def test_messages_reply_all_throws_unauthorized_error() -> None:
    """Test replyAll endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.reply_all.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.reply_all(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply-all", None, 1)


def test_messages_reply_all_throws_forbidden_error() -> None:
    """Test replyAll endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.reply_all.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.reply_all(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply-all", None, 1)


def test_messages_reply_all_throws_too_many_requests_error() -> None:
    """Test replyAll endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.reply_all.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.reply_all(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply-all", None, 1)


def test_messages_reply_all_throws_internal_server_error() -> None:
    """Test replyAll endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.reply_all.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.reply_all(
            inbox_id="inboxId",
            message_id="messageId",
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/reply-all", None, 1)


def test_messages_forward() -> None:
    """Test forward endpoint with WireMock"""
    test_id = "messages.forward.0"
    client = get_client(test_id)
    client.messages.forward(
        inbox_id="inboxId",
        message_id="messageId",
        idempotency_key="Idempotency-Key",
        to=["to"],
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/forward", None, 1)


def test_messages_forward_throws_bad_request_error() -> None:
    """Test forward endpoint error response (BadRequestError) with WireMock"""
    test_id = "messages.forward.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.messages.forward(
            inbox_id="inboxId",
            message_id="messageId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/forward", None, 1)


def test_messages_forward_throws_unauthorized_error() -> None:
    """Test forward endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "messages.forward.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.messages.forward(
            inbox_id="inboxId",
            message_id="messageId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/forward", None, 1)


def test_messages_forward_throws_forbidden_error() -> None:
    """Test forward endpoint error response (ForbiddenError) with WireMock"""
    test_id = "messages.forward.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.messages.forward(
            inbox_id="inboxId",
            message_id="messageId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/forward", None, 1)


def test_messages_forward_throws_too_many_requests_error() -> None:
    """Test forward endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "messages.forward.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.messages.forward(
            inbox_id="inboxId",
            message_id="messageId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/forward", None, 1)


def test_messages_forward_throws_internal_server_error() -> None:
    """Test forward endpoint error response (InternalServerError) with WireMock"""
    test_id = "messages.forward.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.messages.forward(
            inbox_id="inboxId",
            message_id="messageId",
            idempotency_key="idempotencyKey",
            to=["to", "to"],
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/messages/messageId/forward", None, 1)
