import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_lists_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "lists.list_.0"
    client = get_client(test_id)
    client.lists.list()
    verify_request_count(test_id, "GET", "/v1/lists", None, 1)


def test_lists_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "lists.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.lists.list()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/lists", None, 1)


def test_lists_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "lists.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.lists.list()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/lists", None, 1)


def test_lists_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "lists.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.lists.list()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/lists", None, 1)


def test_lists_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "lists.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.lists.list()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/lists", None, 1)


def test_lists_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "lists.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.lists.list()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/lists", None, 1)


def test_lists_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "lists.create.0"
    client = get_client(test_id)
    client.lists.create(
        pod_id="podId",
        name="name",
        kind="allow",
    )
    verify_request_count(test_id, "POST", "/v1/lists", None, 1)


def test_lists_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "lists.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.lists.create(
            pod_id="podId",
            name="x",
            kind="allow",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists", None, 1)


def test_lists_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "lists.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.lists.create(
            pod_id="podId",
            name="x",
            kind="allow",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists", None, 1)


def test_lists_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "lists.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.lists.create(
            pod_id="podId",
            name="x",
            kind="allow",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists", None, 1)


def test_lists_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "lists.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.lists.create(
            pod_id="podId",
            name="x",
            kind="allow",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists", None, 1)


def test_lists_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "lists.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.lists.create(
            pod_id="podId",
            name="x",
            kind="allow",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists", None, 1)


def test_lists_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "lists.delete.0"
    client = get_client(test_id)
    client.lists.delete(
        list_id="listId",
    )
    verify_request_count(test_id, "DELETE", "/v1/lists/listId", None, 1)


def test_lists_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "lists.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.lists.delete(
            list_id="listId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId", None, 1)


def test_lists_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "lists.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.lists.delete(
            list_id="listId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId", None, 1)


def test_lists_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "lists.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.lists.delete(
            list_id="listId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId", None, 1)


def test_lists_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "lists.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.lists.delete(
            list_id="listId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId", None, 1)


def test_lists_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "lists.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.lists.delete(
            list_id="listId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId", None, 1)


def test_lists_add_entry() -> None:
    """Test addEntry endpoint with WireMock"""
    test_id = "lists.add_entry.0"
    client = get_client(test_id)
    client.lists.add_entry(
        list_id="listId",
        address_pattern="addressPattern",
    )
    verify_request_count(test_id, "POST", "/v1/lists/listId/entries", None, 1)


def test_lists_add_entry_throws_bad_request_error() -> None:
    """Test addEntry endpoint error response (BadRequestError) with WireMock"""
    test_id = "lists.add_entry.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.lists.add_entry(
            list_id="listId",
            address_pattern="foo",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists/listId/entries", None, 1)


def test_lists_add_entry_throws_unauthorized_error() -> None:
    """Test addEntry endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "lists.add_entry.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.lists.add_entry(
            list_id="listId",
            address_pattern="foo",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists/listId/entries", None, 1)


def test_lists_add_entry_throws_forbidden_error() -> None:
    """Test addEntry endpoint error response (ForbiddenError) with WireMock"""
    test_id = "lists.add_entry.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.lists.add_entry(
            list_id="listId",
            address_pattern="foo",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists/listId/entries", None, 1)


def test_lists_add_entry_throws_too_many_requests_error() -> None:
    """Test addEntry endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "lists.add_entry.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.lists.add_entry(
            list_id="listId",
            address_pattern="foo",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists/listId/entries", None, 1)


def test_lists_add_entry_throws_internal_server_error() -> None:
    """Test addEntry endpoint error response (InternalServerError) with WireMock"""
    test_id = "lists.add_entry.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.lists.add_entry(
            list_id="listId",
            address_pattern="foo",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/lists/listId/entries", None, 1)


def test_lists_remove_entry() -> None:
    """Test removeEntry endpoint with WireMock"""
    test_id = "lists.remove_entry.0"
    client = get_client(test_id)
    client.lists.remove_entry(
        list_id="listId",
    )
    verify_request_count(test_id, "DELETE", "/v1/lists/listId/entries", None, 1)


def test_lists_remove_entry_throws_bad_request_error() -> None:
    """Test removeEntry endpoint error response (BadRequestError) with WireMock"""
    test_id = "lists.remove_entry.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.lists.remove_entry(
            list_id="listId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId/entries", None, 1)


def test_lists_remove_entry_throws_unauthorized_error() -> None:
    """Test removeEntry endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "lists.remove_entry.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.lists.remove_entry(
            list_id="listId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId/entries", None, 1)


def test_lists_remove_entry_throws_forbidden_error() -> None:
    """Test removeEntry endpoint error response (ForbiddenError) with WireMock"""
    test_id = "lists.remove_entry.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.lists.remove_entry(
            list_id="listId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId/entries", None, 1)


def test_lists_remove_entry_throws_too_many_requests_error() -> None:
    """Test removeEntry endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "lists.remove_entry.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.lists.remove_entry(
            list_id="listId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId/entries", None, 1)


def test_lists_remove_entry_throws_internal_server_error() -> None:
    """Test removeEntry endpoint error response (InternalServerError) with WireMock"""
    test_id = "lists.remove_entry.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.lists.remove_entry(
            list_id="listId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/lists/listId/entries", None, 1)
