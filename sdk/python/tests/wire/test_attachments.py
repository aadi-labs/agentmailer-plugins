import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_attachments_upload() -> None:
    """Test upload endpoint with WireMock"""
    test_id = "attachments.upload.0"
    client = get_client(test_id)
    client.attachments.upload(
        inbox_id="inboxId",
        filename="filename",
        content_type="contentType",
        size=1,
        checksum_sha256="checksumSha256",
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments", None, 1)


def test_attachments_upload_throws_bad_request_error() -> None:
    """Test upload endpoint error response (BadRequestError) with WireMock"""
    test_id = "attachments.upload.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.attachments.upload(
            inbox_id="inboxId",
            filename="x",
            content_type="x",
            size=31457280,
            checksum_sha256="checksumSha256",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments", None, 1)


def test_attachments_upload_throws_unauthorized_error() -> None:
    """Test upload endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "attachments.upload.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.attachments.upload(
            inbox_id="inboxId",
            filename="x",
            content_type="x",
            size=31457280,
            checksum_sha256="checksumSha256",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments", None, 1)


def test_attachments_upload_throws_forbidden_error() -> None:
    """Test upload endpoint error response (ForbiddenError) with WireMock"""
    test_id = "attachments.upload.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.attachments.upload(
            inbox_id="inboxId",
            filename="x",
            content_type="x",
            size=31457280,
            checksum_sha256="checksumSha256",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments", None, 1)


def test_attachments_upload_throws_too_many_requests_error() -> None:
    """Test upload endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "attachments.upload.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.attachments.upload(
            inbox_id="inboxId",
            filename="x",
            content_type="x",
            size=31457280,
            checksum_sha256="checksumSha256",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments", None, 1)


def test_attachments_upload_throws_internal_server_error() -> None:
    """Test upload endpoint error response (InternalServerError) with WireMock"""
    test_id = "attachments.upload.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.attachments.upload(
            inbox_id="inboxId",
            filename="x",
            content_type="x",
            size=31457280,
            checksum_sha256="checksumSha256",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments", None, 1)


def test_attachments_complete() -> None:
    """Test complete endpoint with WireMock"""
    test_id = "attachments.complete.0"
    client = get_client(test_id)
    client.attachments.complete(
        inbox_id="inboxId",
        attachment_id="attachmentId",
    )
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments/attachmentId/complete", None, 1)


def test_attachments_complete_throws_bad_request_error() -> None:
    """Test complete endpoint error response (BadRequestError) with WireMock"""
    test_id = "attachments.complete.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.attachments.complete(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments/attachmentId/complete", None, 1)


def test_attachments_complete_throws_unauthorized_error() -> None:
    """Test complete endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "attachments.complete.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.attachments.complete(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments/attachmentId/complete", None, 1)


def test_attachments_complete_throws_forbidden_error() -> None:
    """Test complete endpoint error response (ForbiddenError) with WireMock"""
    test_id = "attachments.complete.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.attachments.complete(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments/attachmentId/complete", None, 1)


def test_attachments_complete_throws_too_many_requests_error() -> None:
    """Test complete endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "attachments.complete.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.attachments.complete(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments/attachmentId/complete", None, 1)


def test_attachments_complete_throws_internal_server_error() -> None:
    """Test complete endpoint error response (InternalServerError) with WireMock"""
    test_id = "attachments.complete.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.attachments.complete(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/inboxes/inboxId/attachments/attachmentId/complete", None, 1)


def test_attachments_download() -> None:
    """Test download endpoint with WireMock"""
    test_id = "attachments.download.0"
    client = get_client(test_id)
    client.attachments.download(
        inbox_id="inboxId",
        attachment_id="attachmentId",
    )
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/attachments/attachmentId/download", None, 1)


def test_attachments_download_throws_bad_request_error() -> None:
    """Test download endpoint error response (BadRequestError) with WireMock"""
    test_id = "attachments.download.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.attachments.download(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/attachments/attachmentId/download", None, 1)


def test_attachments_download_throws_unauthorized_error() -> None:
    """Test download endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "attachments.download.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.attachments.download(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/attachments/attachmentId/download", None, 1)


def test_attachments_download_throws_forbidden_error() -> None:
    """Test download endpoint error response (ForbiddenError) with WireMock"""
    test_id = "attachments.download.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.attachments.download(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/attachments/attachmentId/download", None, 1)


def test_attachments_download_throws_too_many_requests_error() -> None:
    """Test download endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "attachments.download.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.attachments.download(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/attachments/attachmentId/download", None, 1)


def test_attachments_download_throws_internal_server_error() -> None:
    """Test download endpoint error response (InternalServerError) with WireMock"""
    test_id = "attachments.download.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.attachments.download(
            inbox_id="inboxId",
            attachment_id="attachmentId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/inboxes/inboxId/attachments/attachmentId/download", None, 1)
