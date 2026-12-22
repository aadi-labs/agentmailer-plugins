import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_billing_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "billing.get.0"
    client = get_client(test_id)
    client.billing.get()
    verify_request_count(test_id, "GET", "/v1/billing", None, 1)


def test_billing_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "billing.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.billing.get()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/billing", None, 1)


def test_billing_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "billing.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.billing.get()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/billing", None, 1)


def test_billing_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "billing.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.billing.get()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/billing", None, 1)


def test_billing_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "billing.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.billing.get()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/billing", None, 1)


def test_billing_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "billing.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.billing.get()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/billing", None, 1)


def test_billing_create_checkout() -> None:
    """Test createCheckout endpoint with WireMock"""
    test_id = "billing.create_checkout.0"
    client = get_client(test_id)
    client.billing.create_checkout()
    verify_request_count(test_id, "POST", "/v1/billing/checkout", None, 1)


def test_billing_create_checkout_throws_bad_request_error() -> None:
    """Test createCheckout endpoint error response (BadRequestError) with WireMock"""
    test_id = "billing.create_checkout.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.billing.create_checkout()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/checkout", None, 1)


def test_billing_create_checkout_throws_unauthorized_error() -> None:
    """Test createCheckout endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "billing.create_checkout.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.billing.create_checkout()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/checkout", None, 1)


def test_billing_create_checkout_throws_forbidden_error() -> None:
    """Test createCheckout endpoint error response (ForbiddenError) with WireMock"""
    test_id = "billing.create_checkout.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.billing.create_checkout()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/checkout", None, 1)


def test_billing_create_checkout_throws_too_many_requests_error() -> None:
    """Test createCheckout endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "billing.create_checkout.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.billing.create_checkout()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/checkout", None, 1)


def test_billing_create_checkout_throws_internal_server_error() -> None:
    """Test createCheckout endpoint error response (InternalServerError) with WireMock"""
    test_id = "billing.create_checkout.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.billing.create_checkout()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/checkout", None, 1)


def test_billing_create_portal() -> None:
    """Test createPortal endpoint with WireMock"""
    test_id = "billing.create_portal.0"
    client = get_client(test_id)
    client.billing.create_portal()
    verify_request_count(test_id, "POST", "/v1/billing/portal", None, 1)


def test_billing_create_portal_throws_bad_request_error() -> None:
    """Test createPortal endpoint error response (BadRequestError) with WireMock"""
    test_id = "billing.create_portal.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.billing.create_portal()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/portal", None, 1)


def test_billing_create_portal_throws_unauthorized_error() -> None:
    """Test createPortal endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "billing.create_portal.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.billing.create_portal()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/portal", None, 1)


def test_billing_create_portal_throws_forbidden_error() -> None:
    """Test createPortal endpoint error response (ForbiddenError) with WireMock"""
    test_id = "billing.create_portal.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.billing.create_portal()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/portal", None, 1)


def test_billing_create_portal_throws_too_many_requests_error() -> None:
    """Test createPortal endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "billing.create_portal.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.billing.create_portal()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/portal", None, 1)


def test_billing_create_portal_throws_internal_server_error() -> None:
    """Test createPortal endpoint error response (InternalServerError) with WireMock"""
    test_id = "billing.create_portal.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.billing.create_portal()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/billing/portal", None, 1)
