import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_labels_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "labels.list_.0"
    client = get_client(test_id)
    client.labels.list()
    verify_request_count(test_id, "GET", "/v1/labels", None, 1)


def test_labels_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "labels.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.labels.list()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/labels", None, 1)


def test_labels_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "labels.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.labels.list()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/labels", None, 1)


def test_labels_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "labels.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.labels.list()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/labels", None, 1)


def test_labels_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "labels.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.labels.list()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/labels", None, 1)


def test_labels_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "labels.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.labels.list()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/labels", None, 1)


def test_labels_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "labels.create.0"
    client = get_client(test_id)
    client.labels.create(
        pod_id="podId",
        name="name",
    )
    verify_request_count(test_id, "POST", "/v1/labels", None, 1)


def test_labels_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "labels.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.labels.create(
            pod_id="podId",
            name="x",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/labels", None, 1)


def test_labels_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "labels.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.labels.create(
            pod_id="podId",
            name="x",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/labels", None, 1)


def test_labels_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "labels.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.labels.create(
            pod_id="podId",
            name="x",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/labels", None, 1)


def test_labels_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "labels.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.labels.create(
            pod_id="podId",
            name="x",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/labels", None, 1)


def test_labels_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "labels.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.labels.create(
            pod_id="podId",
            name="x",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/labels", None, 1)


def test_labels_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "labels.delete.0"
    client = get_client(test_id)
    client.labels.delete(
        label_id="labelId",
    )
    verify_request_count(test_id, "DELETE", "/v1/labels/labelId", None, 1)


def test_labels_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "labels.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.labels.delete(
            label_id="labelId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/labels/labelId", None, 1)


def test_labels_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "labels.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.labels.delete(
            label_id="labelId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/labels/labelId", None, 1)


def test_labels_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "labels.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.labels.delete(
            label_id="labelId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/labels/labelId", None, 1)


def test_labels_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "labels.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.labels.delete(
            label_id="labelId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/labels/labelId", None, 1)


def test_labels_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "labels.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.labels.delete(
            label_id="labelId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/labels/labelId", None, 1)


def test_labels_update_message() -> None:
    """Test updateMessage endpoint with WireMock"""
    test_id = "labels.update_message.0"
    client = get_client(test_id)
    client.labels.update_message(
        message_id="messageId",
    )
    verify_request_count(test_id, "PATCH", "/v1/messages/messageId/labels", None, 1)


def test_labels_update_message_throws_bad_request_error() -> None:
    """Test updateMessage endpoint error response (BadRequestError) with WireMock"""
    test_id = "labels.update_message.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.labels.update_message(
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
    verify_request_count(test_id, "PATCH", "/v1/messages/messageId/labels", None, 1)


def test_labels_update_message_throws_unauthorized_error() -> None:
    """Test updateMessage endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "labels.update_message.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.labels.update_message(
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
    verify_request_count(test_id, "PATCH", "/v1/messages/messageId/labels", None, 1)


def test_labels_update_message_throws_forbidden_error() -> None:
    """Test updateMessage endpoint error response (ForbiddenError) with WireMock"""
    test_id = "labels.update_message.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.labels.update_message(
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
    verify_request_count(test_id, "PATCH", "/v1/messages/messageId/labels", None, 1)


def test_labels_update_message_throws_too_many_requests_error() -> None:
    """Test updateMessage endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "labels.update_message.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.labels.update_message(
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
    verify_request_count(test_id, "PATCH", "/v1/messages/messageId/labels", None, 1)


def test_labels_update_message_throws_internal_server_error() -> None:
    """Test updateMessage endpoint error response (InternalServerError) with WireMock"""
    test_id = "labels.update_message.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.labels.update_message(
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
    verify_request_count(test_id, "PATCH", "/v1/messages/messageId/labels", None, 1)


def test_labels_update_thread() -> None:
    """Test updateThread endpoint with WireMock"""
    test_id = "labels.update_thread.0"
    client = get_client(test_id)
    client.labels.update_thread(
        thread_id="threadId",
    )
    verify_request_count(test_id, "PATCH", "/v1/threads/threadId/labels", None, 1)


def test_labels_update_thread_throws_bad_request_error() -> None:
    """Test updateThread endpoint error response (BadRequestError) with WireMock"""
    test_id = "labels.update_thread.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.labels.update_thread(
            thread_id="threadId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/threads/threadId/labels", None, 1)


def test_labels_update_thread_throws_unauthorized_error() -> None:
    """Test updateThread endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "labels.update_thread.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.labels.update_thread(
            thread_id="threadId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/threads/threadId/labels", None, 1)


def test_labels_update_thread_throws_forbidden_error() -> None:
    """Test updateThread endpoint error response (ForbiddenError) with WireMock"""
    test_id = "labels.update_thread.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.labels.update_thread(
            thread_id="threadId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/threads/threadId/labels", None, 1)


def test_labels_update_thread_throws_too_many_requests_error() -> None:
    """Test updateThread endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "labels.update_thread.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.labels.update_thread(
            thread_id="threadId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/threads/threadId/labels", None, 1)


def test_labels_update_thread_throws_internal_server_error() -> None:
    """Test updateThread endpoint error response (InternalServerError) with WireMock"""
    test_id = "labels.update_thread.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.labels.update_thread(
            thread_id="threadId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/threads/threadId/labels", None, 1)
