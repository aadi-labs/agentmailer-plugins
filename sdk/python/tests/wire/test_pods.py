import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_pods_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "pods.list_.0"
    client = get_client(test_id)
    client.pods.list()
    verify_request_count(test_id, "GET", "/v1/pods", None, 1)


def test_pods_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "pods.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.pods.list()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/pods", None, 1)


def test_pods_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "pods.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.pods.list()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/pods", None, 1)


def test_pods_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "pods.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.pods.list()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/pods", None, 1)


def test_pods_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "pods.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.pods.list()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/pods", None, 1)


def test_pods_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "pods.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.pods.list()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/pods", None, 1)


def test_pods_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "pods.create.0"
    client = get_client(test_id)
    client.pods.create(
        name="name",
    )
    verify_request_count(test_id, "POST", "/v1/pods", None, 1)


def test_pods_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "pods.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.pods.create(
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
    verify_request_count(test_id, "POST", "/v1/pods", None, 1)


def test_pods_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "pods.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.pods.create(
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
    verify_request_count(test_id, "POST", "/v1/pods", None, 1)


def test_pods_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "pods.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.pods.create(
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
    verify_request_count(test_id, "POST", "/v1/pods", None, 1)


def test_pods_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "pods.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.pods.create(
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
    verify_request_count(test_id, "POST", "/v1/pods", None, 1)


def test_pods_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "pods.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.pods.create(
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
    verify_request_count(test_id, "POST", "/v1/pods", None, 1)


def test_pods_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "pods.get.0"
    client = get_client(test_id)
    client.pods.get(
        pod_id="podId",
    )
    verify_request_count(test_id, "GET", "/v1/pods/podId", None, 1)


def test_pods_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "pods.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.pods.get(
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
    verify_request_count(test_id, "GET", "/v1/pods/podId", None, 1)


def test_pods_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "pods.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.pods.get(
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
    verify_request_count(test_id, "GET", "/v1/pods/podId", None, 1)


def test_pods_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "pods.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.pods.get(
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
    verify_request_count(test_id, "GET", "/v1/pods/podId", None, 1)


def test_pods_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "pods.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.pods.get(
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
    verify_request_count(test_id, "GET", "/v1/pods/podId", None, 1)


def test_pods_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "pods.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.pods.get(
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
    verify_request_count(test_id, "GET", "/v1/pods/podId", None, 1)


def test_pods_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "pods.delete.0"
    client = get_client(test_id)
    client.pods.delete(
        pod_id="podId",
    )
    verify_request_count(test_id, "DELETE", "/v1/pods/podId", None, 1)


def test_pods_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "pods.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.pods.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/pods/podId", None, 1)


def test_pods_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "pods.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.pods.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/pods/podId", None, 1)


def test_pods_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "pods.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.pods.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/pods/podId", None, 1)


def test_pods_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "pods.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.pods.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/pods/podId", None, 1)


def test_pods_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "pods.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.pods.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/pods/podId", None, 1)


def test_pods_update() -> None:
    """Test update endpoint with WireMock"""
    test_id = "pods.update.0"
    client = get_client(test_id)
    client.pods.update(
        pod_id="podId",
        name="name",
    )
    verify_request_count(test_id, "PATCH", "/v1/pods/podId", None, 1)


def test_pods_update_throws_bad_request_error() -> None:
    """Test update endpoint error response (BadRequestError) with WireMock"""
    test_id = "pods.update.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.pods.update(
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
    verify_request_count(test_id, "PATCH", "/v1/pods/podId", None, 1)


def test_pods_update_throws_unauthorized_error() -> None:
    """Test update endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "pods.update.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.pods.update(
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
    verify_request_count(test_id, "PATCH", "/v1/pods/podId", None, 1)


def test_pods_update_throws_forbidden_error() -> None:
    """Test update endpoint error response (ForbiddenError) with WireMock"""
    test_id = "pods.update.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.pods.update(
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
    verify_request_count(test_id, "PATCH", "/v1/pods/podId", None, 1)


def test_pods_update_throws_too_many_requests_error() -> None:
    """Test update endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "pods.update.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.pods.update(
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
    verify_request_count(test_id, "PATCH", "/v1/pods/podId", None, 1)


def test_pods_update_throws_internal_server_error() -> None:
    """Test update endpoint error response (InternalServerError) with WireMock"""
    test_id = "pods.update.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.pods.update(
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
    verify_request_count(test_id, "PATCH", "/v1/pods/podId", None, 1)
