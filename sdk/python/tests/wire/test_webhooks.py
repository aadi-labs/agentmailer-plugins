import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_webhooks_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "webhooks.list_.0"
    client = get_client(test_id)
    client.webhooks.list()
    verify_request_count(test_id, "GET", "/v1/webhooks", None, 1)


def test_webhooks_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "webhooks.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.webhooks.list()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks", None, 1)


def test_webhooks_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "webhooks.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.webhooks.list()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks", None, 1)


def test_webhooks_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "webhooks.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.webhooks.list()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks", None, 1)


def test_webhooks_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "webhooks.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.webhooks.list()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks", None, 1)


def test_webhooks_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "webhooks.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.webhooks.list()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks", None, 1)


def test_webhooks_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "webhooks.create.0"
    client = get_client(test_id)
    client.webhooks.create(
        url="url",
    )
    verify_request_count(test_id, "POST", "/v1/webhooks", None, 1)


def test_webhooks_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "webhooks.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.webhooks.create(
            url="url",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks", None, 1)


def test_webhooks_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "webhooks.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.webhooks.create(
            url="url",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks", None, 1)


def test_webhooks_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "webhooks.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.webhooks.create(
            url="url",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks", None, 1)


def test_webhooks_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "webhooks.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.webhooks.create(
            url="url",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks", None, 1)


def test_webhooks_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "webhooks.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.webhooks.create(
            url="url",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks", None, 1)


def test_webhooks_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "webhooks.get.0"
    client = get_client(test_id)
    client.webhooks.get(
        webhook_id="webhookId",
    )
    verify_request_count(test_id, "GET", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "webhooks.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.webhooks.get(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "webhooks.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.webhooks.get(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "webhooks.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.webhooks.get(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "webhooks.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.webhooks.get(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "webhooks.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.webhooks.get(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "webhooks.delete.0"
    client = get_client(test_id)
    client.webhooks.delete(
        webhook_id="webhookId",
    )
    verify_request_count(test_id, "DELETE", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "webhooks.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.webhooks.delete(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "webhooks.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.webhooks.delete(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "webhooks.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.webhooks.delete(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "webhooks.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.webhooks.delete(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "webhooks.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.webhooks.delete(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_update() -> None:
    """Test update endpoint with WireMock"""
    test_id = "webhooks.update.0"
    client = get_client(test_id)
    client.webhooks.update(
        webhook_id="webhookId",
    )
    verify_request_count(test_id, "PATCH", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_update_throws_bad_request_error() -> None:
    """Test update endpoint error response (BadRequestError) with WireMock"""
    test_id = "webhooks.update.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.webhooks.update(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_update_throws_unauthorized_error() -> None:
    """Test update endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "webhooks.update.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.webhooks.update(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_update_throws_forbidden_error() -> None:
    """Test update endpoint error response (ForbiddenError) with WireMock"""
    test_id = "webhooks.update.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.webhooks.update(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_update_throws_too_many_requests_error() -> None:
    """Test update endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "webhooks.update.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.webhooks.update(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_update_throws_internal_server_error() -> None:
    """Test update endpoint error response (InternalServerError) with WireMock"""
    test_id = "webhooks.update.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.webhooks.update(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/webhooks/webhookId", None, 1)


def test_webhooks_rotate_secret() -> None:
    """Test rotateSecret endpoint with WireMock"""
    test_id = "webhooks.rotate_secret.0"
    client = get_client(test_id)
    client.webhooks.rotate_secret(
        webhook_id="webhookId",
    )
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/rotate-secret", None, 1)


def test_webhooks_rotate_secret_throws_bad_request_error() -> None:
    """Test rotateSecret endpoint error response (BadRequestError) with WireMock"""
    test_id = "webhooks.rotate_secret.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.webhooks.rotate_secret(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/rotate-secret", None, 1)


def test_webhooks_rotate_secret_throws_unauthorized_error() -> None:
    """Test rotateSecret endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "webhooks.rotate_secret.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.webhooks.rotate_secret(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/rotate-secret", None, 1)


def test_webhooks_rotate_secret_throws_forbidden_error() -> None:
    """Test rotateSecret endpoint error response (ForbiddenError) with WireMock"""
    test_id = "webhooks.rotate_secret.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.webhooks.rotate_secret(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/rotate-secret", None, 1)


def test_webhooks_rotate_secret_throws_too_many_requests_error() -> None:
    """Test rotateSecret endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "webhooks.rotate_secret.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.webhooks.rotate_secret(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/rotate-secret", None, 1)


def test_webhooks_rotate_secret_throws_internal_server_error() -> None:
    """Test rotateSecret endpoint error response (InternalServerError) with WireMock"""
    test_id = "webhooks.rotate_secret.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.webhooks.rotate_secret(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/rotate-secret", None, 1)


def test_webhooks_test() -> None:
    """Test test endpoint with WireMock"""
    test_id = "webhooks.test.0"
    client = get_client(test_id)
    client.webhooks.test(
        webhook_id="webhookId",
    )
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/test", None, 1)


def test_webhooks_test_throws_bad_request_error() -> None:
    """Test test endpoint error response (BadRequestError) with WireMock"""
    test_id = "webhooks.test.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.webhooks.test(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/test", None, 1)


def test_webhooks_test_throws_unauthorized_error() -> None:
    """Test test endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "webhooks.test.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.webhooks.test(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/test", None, 1)


def test_webhooks_test_throws_forbidden_error() -> None:
    """Test test endpoint error response (ForbiddenError) with WireMock"""
    test_id = "webhooks.test.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.webhooks.test(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/test", None, 1)


def test_webhooks_test_throws_too_many_requests_error() -> None:
    """Test test endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "webhooks.test.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.webhooks.test(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/test", None, 1)


def test_webhooks_test_throws_internal_server_error() -> None:
    """Test test endpoint error response (InternalServerError) with WireMock"""
    test_id = "webhooks.test.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.webhooks.test(
            webhook_id="webhookId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/webhooks/webhookId/test", None, 1)
