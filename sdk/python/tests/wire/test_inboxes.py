import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_inboxes_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "inboxes.list_.0"
    client = get_client(test_id)
    client.inboxes.list()
    verify_request_count(test_id, "GET", "/v1/inboxes", None, 1)


def test_inboxes_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "inboxes.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.inboxes.list()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes", None, 1)


def test_inboxes_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "inboxes.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.inboxes.list()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes", None, 1)


def test_inboxes_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "inboxes.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.inboxes.list()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes", None, 1)


def test_inboxes_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "inboxes.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.inboxes.list()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes", None, 1)


def test_inboxes_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "inboxes.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.inboxes.list()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes", None, 1)


def test_inboxes_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "inboxes.create.0"
    client = get_client(test_id)
    client.inboxes.create()
    verify_request_count(test_id, "POST", "/v1/inboxes", None, 1)


def test_inboxes_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "inboxes.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.inboxes.create()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes", None, 1)


def test_inboxes_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "inboxes.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.inboxes.create()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes", None, 1)


def test_inboxes_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "inboxes.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.inboxes.create()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes", None, 1)


def test_inboxes_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "inboxes.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.inboxes.create()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes", None, 1)


def test_inboxes_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "inboxes.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.inboxes.create()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes", None, 1)


def test_inboxes_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "inboxes.get.0"
    client = get_client(test_id)
    client.inboxes.get(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "inboxes.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.inboxes.get(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "inboxes.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.inboxes.get(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "inboxes.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.inboxes.get(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "inboxes.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.inboxes.get(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "inboxes.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.inboxes.get(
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
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "inboxes.delete.0"
    client = get_client(test_id)
    client.inboxes.delete(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "inboxes.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.inboxes.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "inboxes.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.inboxes.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "inboxes.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.inboxes.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "inboxes.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.inboxes.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "inboxes.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.inboxes.delete(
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
    verify_request_count(test_id, "DELETE", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_update() -> None:
    """Test update endpoint with WireMock"""
    test_id = "inboxes.update.0"
    client = get_client(test_id)
    client.inboxes.update(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_update_throws_bad_request_error() -> None:
    """Test update endpoint error response (BadRequestError) with WireMock"""
    test_id = "inboxes.update.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.inboxes.update(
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_update_throws_unauthorized_error() -> None:
    """Test update endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "inboxes.update.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.inboxes.update(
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_update_throws_forbidden_error() -> None:
    """Test update endpoint error response (ForbiddenError) with WireMock"""
    test_id = "inboxes.update.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.inboxes.update(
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_update_throws_too_many_requests_error() -> None:
    """Test update endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "inboxes.update.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.inboxes.update(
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_update_throws_internal_server_error() -> None:
    """Test update endpoint error response (InternalServerError) with WireMock"""
    test_id = "inboxes.update.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.inboxes.update(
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
    verify_request_count(test_id, "PATCH", "/v1/inboxes/inboxId", None, 1)


def test_inboxes_issue_credentials() -> None:
    """Test issueCredentials endpoint with WireMock"""
    test_id = "inboxes.issue_credentials.0"
    client = get_client(test_id)
    client.inboxes.issue_credentials(
        inbox_id="inboxId",
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/credentials", None, 1)


def test_inboxes_issue_credentials_throws_bad_request_error() -> None:
    """Test issueCredentials endpoint error response (BadRequestError) with WireMock"""
    test_id = "inboxes.issue_credentials.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.inboxes.issue_credentials(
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/credentials", None, 1)


def test_inboxes_issue_credentials_throws_unauthorized_error() -> None:
    """Test issueCredentials endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "inboxes.issue_credentials.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.inboxes.issue_credentials(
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/credentials", None, 1)


def test_inboxes_issue_credentials_throws_forbidden_error() -> None:
    """Test issueCredentials endpoint error response (ForbiddenError) with WireMock"""
    test_id = "inboxes.issue_credentials.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.inboxes.issue_credentials(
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/credentials", None, 1)


def test_inboxes_issue_credentials_throws_too_many_requests_error() -> None:
    """Test issueCredentials endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "inboxes.issue_credentials.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.inboxes.issue_credentials(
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/credentials", None, 1)


def test_inboxes_issue_credentials_throws_internal_server_error() -> None:
    """Test issueCredentials endpoint error response (InternalServerError) with WireMock"""
    test_id = "inboxes.issue_credentials.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.inboxes.issue_credentials(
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
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/credentials", None, 1)
