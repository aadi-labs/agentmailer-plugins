import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_smartLabels_list_() -> None:
    """Test list endpoint with WireMock"""
    test_id = "smart_labels.list_.0"
    client = get_client(test_id)
    client.smart_labels.list()
    verify_request_count(test_id, "GET", "/v1/smart-labels", None, 1)


def test_smartLabels_list__throws_bad_request_error() -> None:
    """Test list endpoint error response (BadRequestError) with WireMock"""
    test_id = "smart_labels.list_.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.smart_labels.list()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels", None, 1)


def test_smartLabels_list__throws_unauthorized_error() -> None:
    """Test list endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "smart_labels.list_.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.smart_labels.list()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels", None, 1)


def test_smartLabels_list__throws_forbidden_error() -> None:
    """Test list endpoint error response (ForbiddenError) with WireMock"""
    test_id = "smart_labels.list_.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.smart_labels.list()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels", None, 1)


def test_smartLabels_list__throws_too_many_requests_error() -> None:
    """Test list endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "smart_labels.list_.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.smart_labels.list()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels", None, 1)


def test_smartLabels_list__throws_internal_server_error() -> None:
    """Test list endpoint error response (InternalServerError) with WireMock"""
    test_id = "smart_labels.list_.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.smart_labels.list()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels", None, 1)


def test_smartLabels_create() -> None:
    """Test create endpoint with WireMock"""
    test_id = "smart_labels.create.0"
    client = get_client(test_id)
    client.smart_labels.create(
        name="name",
        label_name="labelName",
        prompt="prompt",
    )
    verify_request_count(test_id, "POST", "/v1/smart-labels", None, 1)


def test_smartLabels_create_throws_bad_request_error() -> None:
    """Test create endpoint error response (BadRequestError) with WireMock"""
    test_id = "smart_labels.create.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.smart_labels.create(
            name="x",
            label_name="x",
            prompt="alpha",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels", None, 1)


def test_smartLabels_create_throws_unauthorized_error() -> None:
    """Test create endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "smart_labels.create.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.smart_labels.create(
            name="x",
            label_name="x",
            prompt="alpha",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels", None, 1)


def test_smartLabels_create_throws_forbidden_error() -> None:
    """Test create endpoint error response (ForbiddenError) with WireMock"""
    test_id = "smart_labels.create.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.smart_labels.create(
            name="x",
            label_name="x",
            prompt="alpha",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels", None, 1)


def test_smartLabels_create_throws_too_many_requests_error() -> None:
    """Test create endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "smart_labels.create.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.smart_labels.create(
            name="x",
            label_name="x",
            prompt="alpha",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels", None, 1)


def test_smartLabels_create_throws_internal_server_error() -> None:
    """Test create endpoint error response (InternalServerError) with WireMock"""
    test_id = "smart_labels.create.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.smart_labels.create(
            name="x",
            label_name="x",
            prompt="alpha",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels", None, 1)


def test_smartLabels_preview() -> None:
    """Test preview endpoint with WireMock"""
    test_id = "smart_labels.preview.0"
    client = get_client(test_id)
    client.smart_labels.preview(
        prompt="prompt",
    )
    verify_request_count(test_id, "POST", "/v1/smart-labels/preview", None, 1)


def test_smartLabels_preview_throws_bad_request_error() -> None:
    """Test preview endpoint error response (BadRequestError) with WireMock"""
    test_id = "smart_labels.preview.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.smart_labels.preview(
            prompt="alpha",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels/preview", None, 1)


def test_smartLabels_preview_throws_unauthorized_error() -> None:
    """Test preview endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "smart_labels.preview.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.smart_labels.preview(
            prompt="alpha",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels/preview", None, 1)


def test_smartLabels_preview_throws_forbidden_error() -> None:
    """Test preview endpoint error response (ForbiddenError) with WireMock"""
    test_id = "smart_labels.preview.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.smart_labels.preview(
            prompt="alpha",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels/preview", None, 1)


def test_smartLabels_preview_throws_too_many_requests_error() -> None:
    """Test preview endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "smart_labels.preview.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.smart_labels.preview(
            prompt="alpha",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels/preview", None, 1)


def test_smartLabels_preview_throws_internal_server_error() -> None:
    """Test preview endpoint error response (InternalServerError) with WireMock"""
    test_id = "smart_labels.preview.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.smart_labels.preview(
            prompt="alpha",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/smart-labels/preview", None, 1)


def test_smartLabels_get() -> None:
    """Test get endpoint with WireMock"""
    test_id = "smart_labels.get.0"
    client = get_client(test_id)
    client.smart_labels.get(
        smart_label_id="smartLabelId",
    )
    verify_request_count(test_id, "GET", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_get_throws_bad_request_error() -> None:
    """Test get endpoint error response (BadRequestError) with WireMock"""
    test_id = "smart_labels.get.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.smart_labels.get(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_get_throws_unauthorized_error() -> None:
    """Test get endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "smart_labels.get.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.smart_labels.get(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_get_throws_forbidden_error() -> None:
    """Test get endpoint error response (ForbiddenError) with WireMock"""
    test_id = "smart_labels.get.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.smart_labels.get(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_get_throws_too_many_requests_error() -> None:
    """Test get endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "smart_labels.get.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.smart_labels.get(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_get_throws_internal_server_error() -> None:
    """Test get endpoint error response (InternalServerError) with WireMock"""
    test_id = "smart_labels.get.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.smart_labels.get(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_delete() -> None:
    """Test delete endpoint with WireMock"""
    test_id = "smart_labels.delete.0"
    client = get_client(test_id)
    client.smart_labels.delete(
        smart_label_id="smartLabelId",
    )
    verify_request_count(test_id, "DELETE", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_delete_throws_bad_request_error() -> None:
    """Test delete endpoint error response (BadRequestError) with WireMock"""
    test_id = "smart_labels.delete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.smart_labels.delete(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_delete_throws_unauthorized_error() -> None:
    """Test delete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "smart_labels.delete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.smart_labels.delete(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_delete_throws_forbidden_error() -> None:
    """Test delete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "smart_labels.delete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.smart_labels.delete(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_delete_throws_too_many_requests_error() -> None:
    """Test delete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "smart_labels.delete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.smart_labels.delete(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_delete_throws_internal_server_error() -> None:
    """Test delete endpoint error response (InternalServerError) with WireMock"""
    test_id = "smart_labels.delete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.smart_labels.delete(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_update() -> None:
    """Test update endpoint with WireMock"""
    test_id = "smart_labels.update.0"
    client = get_client(test_id)
    client.smart_labels.update(
        smart_label_id="smartLabelId",
    )
    verify_request_count(test_id, "PATCH", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_update_throws_bad_request_error() -> None:
    """Test update endpoint error response (BadRequestError) with WireMock"""
    test_id = "smart_labels.update.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.smart_labels.update(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_update_throws_unauthorized_error() -> None:
    """Test update endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "smart_labels.update.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.smart_labels.update(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_update_throws_forbidden_error() -> None:
    """Test update endpoint error response (ForbiddenError) with WireMock"""
    test_id = "smart_labels.update.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.smart_labels.update(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_update_throws_too_many_requests_error() -> None:
    """Test update endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "smart_labels.update.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.smart_labels.update(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/smart-labels/smartLabelId", None, 1)


def test_smartLabels_update_throws_internal_server_error() -> None:
    """Test update endpoint error response (InternalServerError) with WireMock"""
    test_id = "smart_labels.update.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.smart_labels.update(
            smart_label_id="smartLabelId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/smart-labels/smartLabelId", None, 1)
