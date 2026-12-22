import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_contacts_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "contacts.list_.0"
    client = get_client(test_id)
    client.contacts.list()
    verify_request_count(test_id, "GET", "/v1/contacts", None, 1)


def test_contacts_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "contacts.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.contacts.list()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts", None, 1)


def test_contacts_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "contacts.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.contacts.list()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts", None, 1)


def test_contacts_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "contacts.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.contacts.list()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts", None, 1)


def test_contacts_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "contacts.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.contacts.list()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts", None, 1)


def test_contacts_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "contacts.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.contacts.list()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts", None, 1)


def test_contacts_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "contacts.create.0"
    client = get_client(test_id)
    client.contacts.create()
    verify_request_count(test_id, "POST", "/v1/contacts", None, 1)


def test_contacts_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "contacts.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.contacts.create()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/contacts", None, 1)


def test_contacts_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "contacts.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.contacts.create()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/contacts", None, 1)


def test_contacts_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "contacts.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.contacts.create()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/contacts", None, 1)


def test_contacts_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "contacts.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.contacts.create()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/contacts", None, 1)


def test_contacts_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "contacts.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.contacts.create()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/contacts", None, 1)


def test_contacts_lookup() -> None:
    """Test lookup endpoint with WireMock"""
    test_id = "contacts.lookup.0"
    client = get_client(test_id)
    client.contacts.lookup()
    verify_request_count(test_id, "GET", "/v1/contacts/lookup", None, 1)


def test_contacts_lookup_throws_bad_request_error() -> None:
    """Test lookup endpoint error response (BadRequestError) with WireMock"""
    test_id = "contacts.lookup.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.contacts.lookup()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/lookup", None, 1)


def test_contacts_lookup_throws_unauthorized_error() -> None:
    """Test lookup endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "contacts.lookup.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.contacts.lookup()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/lookup", None, 1)


def test_contacts_lookup_throws_forbidden_error() -> None:
    """Test lookup endpoint error response (ForbiddenError) with WireMock"""
    test_id = "contacts.lookup.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.contacts.lookup()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/lookup", None, 1)


def test_contacts_lookup_throws_too_many_requests_error() -> None:
    """Test lookup endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "contacts.lookup.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.contacts.lookup()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/lookup", None, 1)


def test_contacts_lookup_throws_internal_server_error() -> None:
    """Test lookup endpoint error response (InternalServerError) with WireMock"""
    test_id = "contacts.lookup.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.contacts.lookup()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/lookup", None, 1)


def test_contacts_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "contacts.get.0"
    client = get_client(test_id)
    client.contacts.get(
        contact_id="contactId",
    )
    verify_request_count(test_id, "GET", "/v1/contacts/contactId", None, 1)


def test_contacts_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "contacts.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.contacts.get(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/contactId", None, 1)


def test_contacts_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "contacts.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.contacts.get(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/contactId", None, 1)


def test_contacts_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "contacts.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.contacts.get(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/contactId", None, 1)


def test_contacts_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "contacts.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.contacts.get(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/contactId", None, 1)


def test_contacts_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "contacts.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.contacts.get(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/contacts/contactId", None, 1)


def test_contacts_update() -> None:
    """Test update endpoint with WireMock"""
    test_id = "contacts.update.0"
    client = get_client(test_id)
    client.contacts.update(
        contact_id="contactId",
    )
    verify_request_count(test_id, "PATCH", "/v1/contacts/contactId", None, 1)


def test_contacts_update_throws_bad_request_error() -> None:
    """Test update endpoint error response (BadRequestError) with WireMock"""
    test_id = "contacts.update.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.contacts.update(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/contacts/contactId", None, 1)


def test_contacts_update_throws_unauthorized_error() -> None:
    """Test update endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "contacts.update.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.contacts.update(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/contacts/contactId", None, 1)


def test_contacts_update_throws_forbidden_error() -> None:
    """Test update endpoint error response (ForbiddenError) with WireMock"""
    test_id = "contacts.update.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.contacts.update(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/contacts/contactId", None, 1)


def test_contacts_update_throws_too_many_requests_error() -> None:
    """Test update endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "contacts.update.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.contacts.update(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/contacts/contactId", None, 1)


def test_contacts_update_throws_internal_server_error() -> None:
    """Test update endpoint error response (InternalServerError) with WireMock"""
    test_id = "contacts.update.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.contacts.update(
            contact_id="contactId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/contacts/contactId", None, 1)
