import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_threads_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "threads.list_.0"
    client = get_client(test_id)
    client.threads.list(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads", None, 1)


def test_threads_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "threads.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.threads.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads", None, 1)


def test_threads_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "threads.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.threads.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads", None, 1)


def test_threads_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "threads.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.threads.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads", None, 1)


def test_threads_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "threads.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.threads.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads", None, 1)


def test_threads_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "threads.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.threads.list(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads", None, 1)


def test_threads_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "threads.get.0"
    client = get_client(test_id)
    client.threads.get(
        inbox_id="inboxId",
        thread_id="threadId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "threads.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.threads.get(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "threads.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.threads.get(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "threads.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.threads.get(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "threads.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.threads.get(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "threads.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.threads.get(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_update_state() -> None:
    """Test updateState endpoint with WireMock"""
    test_id = "threads.update_state.0"
    client = get_client(test_id)
    client.threads.update_state(
        inbox_id="inboxId",
        thread_id="threadId",
    )
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_update_state_throws_bad_request_error() -> None:
    """Test updateState endpoint error response (BadRequestError) with WireMock"""
    test_id = "threads.update_state.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.threads.update_state(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_update_state_throws_unauthorized_error() -> None:
    """Test updateState endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "threads.update_state.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.threads.update_state(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_update_state_throws_forbidden_error() -> None:
    """Test updateState endpoint error response (ForbiddenError) with WireMock"""
    test_id = "threads.update_state.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.threads.update_state(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_update_state_throws_too_many_requests_error() -> None:
    """Test updateState endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "threads.update_state.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.threads.update_state(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/threads/threadId", None, 1)


def test_threads_update_state_throws_internal_server_error() -> None:
    """Test updateState endpoint error response (InternalServerError) with WireMock"""
    test_id = "threads.update_state.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.threads.update_state(
            inbox_id="inboxId",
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId/threads/threadId", None, 1)
