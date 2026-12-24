import pytest
from .conftest import get_client, verify_request_count

from agentmailer import BadRequestError, ForbiddenError, InternalServerError, TooManyRequestsError, UnauthorizedError
from agentmailer.a2a import A2AExternalCallMessage, A2AExternalCallMessagePartsItem
from agentmailer.core.jsonable_encoder import jsonable_encoder


def test_a2A_send_task() -> None:
    """Test sendTask endpoint with WireMock"""
    test_id = "a2a.send_task.0"
    client = get_client(test_id)
    client.a2a.send_task(
        handle="handle",
        a2a_version="1.0",
        jsonrpc="2.0",
        id=None,
        method="method",
    )
    verify_request_count(test_id, "POST", "/a2a/handle", None, 1)


def test_a2A_send_task_throws_bad_request_error() -> None:
    """Test sendTask endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.send_task.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.send_task(
            handle="handle",
            a2a_version="1.0",
            jsonrpc="2.0",
            id=None,
            method="x",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/a2a/handle", None, 1)


def test_a2A_send_task_throws_unauthorized_error() -> None:
    """Test sendTask endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.send_task.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.send_task(
            handle="handle",
            a2a_version="1.0",
            jsonrpc="2.0",
            id=None,
            method="x",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/a2a/handle", None, 1)


def test_a2A_send_task_throws_forbidden_error() -> None:
    """Test sendTask endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.send_task.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.send_task(
            handle="handle",
            a2a_version="1.0",
            jsonrpc="2.0",
            id=None,
            method="x",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/a2a/handle", None, 1)


def test_a2A_send_task_throws_too_many_requests_error() -> None:
    """Test sendTask endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.send_task.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.send_task(
            handle="handle",
            a2a_version="1.0",
            jsonrpc="2.0",
            id=None,
            method="x",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/a2a/handle", None, 1)


def test_a2A_send_task_throws_internal_server_error() -> None:
    """Test sendTask endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.send_task.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.send_task(
            handle="handle",
            a2a_version="1.0",
            jsonrpc="2.0",
            id=None,
            method="x",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/a2a/handle", None, 1)


def test_a2A_get_agent_card() -> None:
    """Test getAgentCard endpoint with WireMock"""
    test_id = "a2a.get_agent_card.0"
    client = get_client(test_id)
    client.a2a.get_agent_card(
        handle="handle",
    )
    verify_request_count(test_id, "GET", "/a2a/handle/.well-known/agent-card.json", None, 1)


def test_a2A_get_agent_card_throws_bad_request_error() -> None:
    """Test getAgentCard endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.get_agent_card.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.get_agent_card(
            handle="handle",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/a2a/handle/.well-known/agent-card.json", None, 1)


def test_a2A_get_agent_card_throws_unauthorized_error() -> None:
    """Test getAgentCard endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.get_agent_card.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.get_agent_card(
            handle="handle",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/a2a/handle/.well-known/agent-card.json", None, 1)


def test_a2A_get_agent_card_throws_forbidden_error() -> None:
    """Test getAgentCard endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.get_agent_card.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.get_agent_card(
            handle="handle",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/a2a/handle/.well-known/agent-card.json", None, 1)


def test_a2A_get_agent_card_throws_too_many_requests_error() -> None:
    """Test getAgentCard endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.get_agent_card.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.get_agent_card(
            handle="handle",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/a2a/handle/.well-known/agent-card.json", None, 1)


def test_a2A_get_agent_card_throws_internal_server_error() -> None:
    """Test getAgentCard endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.get_agent_card.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.get_agent_card(
            handle="handle",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/a2a/handle/.well-known/agent-card.json", None, 1)


def test_a2A_list_tasks() -> None:
    """Test listTasks endpoint with WireMock"""
    test_id = "a2a.list_tasks.0"
    client = get_client(test_id)
    client.a2a.list_tasks()
    verify_request_count(test_id, "GET", "/v1/a2a/tasks", None, 1)


def test_a2A_list_tasks_throws_bad_request_error() -> None:
    """Test listTasks endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.list_tasks.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.list_tasks()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks", None, 1)


def test_a2A_list_tasks_throws_unauthorized_error() -> None:
    """Test listTasks endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.list_tasks.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.list_tasks()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks", None, 1)


def test_a2A_list_tasks_throws_forbidden_error() -> None:
    """Test listTasks endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.list_tasks.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.list_tasks()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks", None, 1)


def test_a2A_list_tasks_throws_too_many_requests_error() -> None:
    """Test listTasks endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.list_tasks.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.list_tasks()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks", None, 1)


def test_a2A_list_tasks_throws_internal_server_error() -> None:
    """Test listTasks endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.list_tasks.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.list_tasks()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks", None, 1)


def test_a2A_get_task() -> None:
    """Test getTask endpoint with WireMock"""
    test_id = "a2a.get_task.0"
    client = get_client(test_id)
    client.a2a.get_task(
        task_id="taskId",
    )
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_get_task_throws_bad_request_error() -> None:
    """Test getTask endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.get_task.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.get_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_get_task_throws_unauthorized_error() -> None:
    """Test getTask endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.get_task.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.get_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_get_task_throws_forbidden_error() -> None:
    """Test getTask endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.get_task.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.get_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_get_task_throws_too_many_requests_error() -> None:
    """Test getTask endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.get_task.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.get_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_get_task_throws_internal_server_error() -> None:
    """Test getTask endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.get_task.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.get_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_update_task() -> None:
    """Test updateTask endpoint with WireMock"""
    test_id = "a2a.update_task.0"
    client = get_client(test_id)
    client.a2a.update_task(
        task_id="taskId",
        state="TASK_STATE_SUBMITTED",
    )
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_update_task_throws_bad_request_error() -> None:
    """Test updateTask endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.update_task.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.update_task(
            task_id="taskId",
            state="TASK_STATE_SUBMITTED",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_update_task_throws_unauthorized_error() -> None:
    """Test updateTask endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.update_task.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.update_task(
            task_id="taskId",
            state="TASK_STATE_SUBMITTED",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_update_task_throws_forbidden_error() -> None:
    """Test updateTask endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.update_task.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.update_task(
            task_id="taskId",
            state="TASK_STATE_SUBMITTED",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_update_task_throws_too_many_requests_error() -> None:
    """Test updateTask endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.update_task.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.update_task(
            task_id="taskId",
            state="TASK_STATE_SUBMITTED",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_update_task_throws_internal_server_error() -> None:
    """Test updateTask endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.update_task.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.update_task(
            task_id="taskId",
            state="TASK_STATE_SUBMITTED",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId", None, 1)


def test_a2A_sync_external_task() -> None:
    """Test syncExternalTask endpoint with WireMock"""
    test_id = "a2a.sync_external_task.0"
    client = get_client(test_id)
    client.a2a.sync_external_task(
        task_id="taskId",
    )
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/sync", None, 1)


def test_a2A_sync_external_task_throws_bad_request_error() -> None:
    """Test syncExternalTask endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.sync_external_task.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.sync_external_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/sync", None, 1)


def test_a2A_sync_external_task_throws_unauthorized_error() -> None:
    """Test syncExternalTask endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.sync_external_task.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.sync_external_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/sync", None, 1)


def test_a2A_sync_external_task_throws_forbidden_error() -> None:
    """Test syncExternalTask endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.sync_external_task.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.sync_external_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/sync", None, 1)


def test_a2A_sync_external_task_throws_too_many_requests_error() -> None:
    """Test syncExternalTask endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.sync_external_task.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.sync_external_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/sync", None, 1)


def test_a2A_sync_external_task_throws_internal_server_error() -> None:
    """Test syncExternalTask endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.sync_external_task.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.sync_external_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/sync", None, 1)


def test_a2A_cancel_task() -> None:
    """Test cancelTask endpoint with WireMock"""
    test_id = "a2a.cancel_task.0"
    client = get_client(test_id)
    client.a2a.cancel_task(
        task_id="taskId",
    )
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/cancel", None, 1)


def test_a2A_cancel_task_throws_bad_request_error() -> None:
    """Test cancelTask endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.cancel_task.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.cancel_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/cancel", None, 1)


def test_a2A_cancel_task_throws_unauthorized_error() -> None:
    """Test cancelTask endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.cancel_task.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.cancel_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/cancel", None, 1)


def test_a2A_cancel_task_throws_forbidden_error() -> None:
    """Test cancelTask endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.cancel_task.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.cancel_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/cancel", None, 1)


def test_a2A_cancel_task_throws_too_many_requests_error() -> None:
    """Test cancelTask endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.cancel_task.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.cancel_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/cancel", None, 1)


def test_a2A_cancel_task_throws_internal_server_error() -> None:
    """Test cancelTask endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.cancel_task.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.cancel_task(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/cancel", None, 1)


def test_a2A_list_push_configs() -> None:
    """Test listPushConfigs endpoint with WireMock"""
    test_id = "a2a.list_push_configs.0"
    client = get_client(test_id)
    client.a2a.list_push_configs(
        task_id="taskId",
    )
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_list_push_configs_throws_bad_request_error() -> None:
    """Test listPushConfigs endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.list_push_configs.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.list_push_configs(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_list_push_configs_throws_unauthorized_error() -> None:
    """Test listPushConfigs endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.list_push_configs.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.list_push_configs(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_list_push_configs_throws_forbidden_error() -> None:
    """Test listPushConfigs endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.list_push_configs.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.list_push_configs(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_list_push_configs_throws_too_many_requests_error() -> None:
    """Test listPushConfigs endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.list_push_configs.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.list_push_configs(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_list_push_configs_throws_internal_server_error() -> None:
    """Test listPushConfigs endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.list_push_configs.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.list_push_configs(
            task_id="taskId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_create_push_config() -> None:
    """Test createPushConfig endpoint with WireMock"""
    test_id = "a2a.create_push_config.0"
    client = get_client(test_id)
    client.a2a.create_push_config(
        task_id="taskId",
        url="url",
    )
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_create_push_config_throws_bad_request_error() -> None:
    """Test createPushConfig endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.create_push_config.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.create_push_config(
            task_id="taskId",
            url="x",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_create_push_config_throws_unauthorized_error() -> None:
    """Test createPushConfig endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.create_push_config.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.create_push_config(
            task_id="taskId",
            url="x",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_create_push_config_throws_forbidden_error() -> None:
    """Test createPushConfig endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.create_push_config.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.create_push_config(
            task_id="taskId",
            url="x",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_create_push_config_throws_too_many_requests_error() -> None:
    """Test createPushConfig endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.create_push_config.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.create_push_config(
            task_id="taskId",
            url="x",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_create_push_config_throws_internal_server_error() -> None:
    """Test createPushConfig endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.create_push_config.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.create_push_config(
            task_id="taskId",
            url="x",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/tasks/taskId/push-configs", None, 1)


def test_a2A_get_push_config() -> None:
    """Test getPushConfig endpoint with WireMock"""
    test_id = "a2a.get_push_config.0"
    client = get_client(test_id)
    client.a2a.get_push_config(
        task_id="taskId",
        config_id="configId",
    )
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_get_push_config_throws_bad_request_error() -> None:
    """Test getPushConfig endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.get_push_config.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.get_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_get_push_config_throws_unauthorized_error() -> None:
    """Test getPushConfig endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.get_push_config.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.get_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_get_push_config_throws_forbidden_error() -> None:
    """Test getPushConfig endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.get_push_config.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.get_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_get_push_config_throws_too_many_requests_error() -> None:
    """Test getPushConfig endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.get_push_config.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.get_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_get_push_config_throws_internal_server_error() -> None:
    """Test getPushConfig endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.get_push_config.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.get_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_delete_push_config() -> None:
    """Test deletePushConfig endpoint with WireMock"""
    test_id = "a2a.delete_push_config.0"
    client = get_client(test_id)
    client.a2a.delete_push_config(
        task_id="taskId",
        config_id="configId",
    )
    verify_request_count(test_id, "DELETE", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_delete_push_config_throws_bad_request_error() -> None:
    """Test deletePushConfig endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.delete_push_config.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.delete_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_delete_push_config_throws_unauthorized_error() -> None:
    """Test deletePushConfig endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.delete_push_config.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.delete_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_delete_push_config_throws_forbidden_error() -> None:
    """Test deletePushConfig endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.delete_push_config.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.delete_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_delete_push_config_throws_too_many_requests_error() -> None:
    """Test deletePushConfig endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.delete_push_config.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.delete_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_delete_push_config_throws_internal_server_error() -> None:
    """Test deletePushConfig endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.delete_push_config.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.delete_push_config(
            task_id="taskId",
            config_id="configId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "DELETE", "/v1/a2a/tasks/taskId/push-configs/configId", None, 1)


def test_a2A_search_messages() -> None:
    """Test searchMessages endpoint with WireMock"""
    test_id = "a2a.search_messages.0"
    client = get_client(test_id)
    client.a2a.search_messages()
    verify_request_count(test_id, "GET", "/v1/a2a/messages", None, 1)


def test_a2A_search_messages_throws_bad_request_error() -> None:
    """Test searchMessages endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.search_messages.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.search_messages()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/messages", None, 1)


def test_a2A_search_messages_throws_unauthorized_error() -> None:
    """Test searchMessages endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.search_messages.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.search_messages()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/messages", None, 1)


def test_a2A_search_messages_throws_forbidden_error() -> None:
    """Test searchMessages endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.search_messages.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.search_messages()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/messages", None, 1)


def test_a2A_search_messages_throws_too_many_requests_error() -> None:
    """Test searchMessages endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.search_messages.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.search_messages()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/messages", None, 1)


def test_a2A_search_messages_throws_internal_server_error() -> None:
    """Test searchMessages endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.search_messages.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.search_messages()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/messages", None, 1)


def test_a2A_list_contexts() -> None:
    """Test listContexts endpoint with WireMock"""
    test_id = "a2a.list_contexts.0"
    client = get_client(test_id)
    client.a2a.list_contexts()
    verify_request_count(test_id, "GET", "/v1/a2a/contexts", None, 1)


def test_a2A_list_contexts_throws_bad_request_error() -> None:
    """Test listContexts endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.list_contexts.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.list_contexts()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts", None, 1)


def test_a2A_list_contexts_throws_unauthorized_error() -> None:
    """Test listContexts endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.list_contexts.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.list_contexts()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts", None, 1)


def test_a2A_list_contexts_throws_forbidden_error() -> None:
    """Test listContexts endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.list_contexts.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.list_contexts()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts", None, 1)


def test_a2A_list_contexts_throws_too_many_requests_error() -> None:
    """Test listContexts endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.list_contexts.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.list_contexts()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts", None, 1)


def test_a2A_list_contexts_throws_internal_server_error() -> None:
    """Test listContexts endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.list_contexts.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.list_contexts()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts", None, 1)


def test_a2A_get_context() -> None:
    """Test getContext endpoint with WireMock"""
    test_id = "a2a.get_context.0"
    client = get_client(test_id)
    client.a2a.get_context(
        context_id="contextId",
    )
    verify_request_count(test_id, "GET", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_get_context_throws_bad_request_error() -> None:
    """Test getContext endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.get_context.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.get_context(
            context_id="contextId",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_get_context_throws_unauthorized_error() -> None:
    """Test getContext endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.get_context.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.get_context(
            context_id="contextId",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_get_context_throws_forbidden_error() -> None:
    """Test getContext endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.get_context.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.get_context(
            context_id="contextId",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_get_context_throws_too_many_requests_error() -> None:
    """Test getContext endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.get_context.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.get_context(
            context_id="contextId",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_get_context_throws_internal_server_error() -> None:
    """Test getContext endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.get_context.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.get_context(
            context_id="contextId",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_rename_context() -> None:
    """Test renameContext endpoint with WireMock"""
    test_id = "a2a.rename_context.0"
    client = get_client(test_id)
    client.a2a.rename_context(
        context_id="contextId",
        name="name",
    )
    verify_request_count(test_id, "PATCH", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_rename_context_throws_bad_request_error() -> None:
    """Test renameContext endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.rename_context.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.rename_context(
            context_id="contextId",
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
    verify_request_count(test_id, "PATCH", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_rename_context_throws_unauthorized_error() -> None:
    """Test renameContext endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.rename_context.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.rename_context(
            context_id="contextId",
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
    verify_request_count(test_id, "PATCH", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_rename_context_throws_forbidden_error() -> None:
    """Test renameContext endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.rename_context.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.rename_context(
            context_id="contextId",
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
    verify_request_count(test_id, "PATCH", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_rename_context_throws_too_many_requests_error() -> None:
    """Test renameContext endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.rename_context.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.rename_context(
            context_id="contextId",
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
    verify_request_count(test_id, "PATCH", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_rename_context_throws_internal_server_error() -> None:
    """Test renameContext endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.rename_context.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.rename_context(
            context_id="contextId",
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
    verify_request_count(test_id, "PATCH", "/v1/a2a/contexts/contextId", None, 1)


def test_a2A_search_directory() -> None:
    """Test searchDirectory endpoint with WireMock"""
    test_id = "a2a.search_directory.0"
    client = get_client(test_id)
    client.a2a.search_directory()
    verify_request_count(test_id, "GET", "/v1/a2a/directory", None, 1)


def test_a2A_search_directory_throws_bad_request_error() -> None:
    """Test searchDirectory endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.search_directory.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.search_directory()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/directory", None, 1)


def test_a2A_search_directory_throws_unauthorized_error() -> None:
    """Test searchDirectory endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.search_directory.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.search_directory()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/directory", None, 1)


def test_a2A_search_directory_throws_forbidden_error() -> None:
    """Test searchDirectory endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.search_directory.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.search_directory()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/directory", None, 1)


def test_a2A_search_directory_throws_too_many_requests_error() -> None:
    """Test searchDirectory endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.search_directory.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.search_directory()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/directory", None, 1)


def test_a2A_search_directory_throws_internal_server_error() -> None:
    """Test searchDirectory endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.search_directory.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.search_directory()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/directory", None, 1)


def test_a2A_call_external() -> None:
    """Test callExternal endpoint with WireMock"""
    test_id = "a2a.call_external.0"
    client = get_client(test_id)
    client.a2a.call_external(
        target_card_url="targetCardUrl",
        message=A2AExternalCallMessage(
            message_id="messageId",
            role="ROLE_USER",
            parts=[A2AExternalCallMessagePartsItem()],
        ),
    )
    verify_request_count(test_id, "POST", "/v1/a2a/call", None, 1)


def test_a2A_call_external_throws_bad_request_error() -> None:
    """Test callExternal endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.call_external.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.call_external(
            target_card_url="targetCardUrl",
            message=A2AExternalCallMessage(
                message_id="x",
                role="ROLE_USER",
                parts=[A2AExternalCallMessagePartsItem(), A2AExternalCallMessagePartsItem()],
            ),
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/call", None, 1)


def test_a2A_call_external_throws_unauthorized_error() -> None:
    """Test callExternal endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.call_external.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.call_external(
            target_card_url="targetCardUrl",
            message=A2AExternalCallMessage(
                message_id="x",
                role="ROLE_USER",
                parts=[A2AExternalCallMessagePartsItem(), A2AExternalCallMessagePartsItem()],
            ),
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/call", None, 1)


def test_a2A_call_external_throws_forbidden_error() -> None:
    """Test callExternal endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.call_external.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.call_external(
            target_card_url="targetCardUrl",
            message=A2AExternalCallMessage(
                message_id="x",
                role="ROLE_USER",
                parts=[A2AExternalCallMessagePartsItem(), A2AExternalCallMessagePartsItem()],
            ),
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/call", None, 1)


def test_a2A_call_external_throws_too_many_requests_error() -> None:
    """Test callExternal endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.call_external.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.call_external(
            target_card_url="targetCardUrl",
            message=A2AExternalCallMessage(
                message_id="x",
                role="ROLE_USER",
                parts=[A2AExternalCallMessagePartsItem(), A2AExternalCallMessagePartsItem()],
            ),
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/call", None, 1)


def test_a2A_call_external_throws_internal_server_error() -> None:
    """Test callExternal endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.call_external.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.call_external(
            target_card_url="targetCardUrl",
            message=A2AExternalCallMessage(
                message_id="x",
                role="ROLE_USER",
                parts=[A2AExternalCallMessagePartsItem(), A2AExternalCallMessagePartsItem()],
            ),
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "POST", "/v1/a2a/call", None, 1)


def test_a2A_preview_invitation() -> None:
    """Test previewInvitation endpoint with WireMock"""
    test_id = "a2a.preview_invitation.0"
    client = get_client(test_id)
    client.a2a.preview_invitation(
        token="token",
    )
    verify_request_count(test_id, "GET", "/v1/a2a/invitations/token", None, 1)


def test_a2A_preview_invitation_throws_bad_request_error() -> None:
    """Test previewInvitation endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.preview_invitation.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.preview_invitation(
            token="token",
        )
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/invitations/token", None, 1)


def test_a2A_preview_invitation_throws_unauthorized_error() -> None:
    """Test previewInvitation endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.preview_invitation.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.preview_invitation(
            token="token",
        )
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/invitations/token", None, 1)


def test_a2A_preview_invitation_throws_forbidden_error() -> None:
    """Test previewInvitation endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.preview_invitation.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.preview_invitation(
            token="token",
        )
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/invitations/token", None, 1)


def test_a2A_preview_invitation_throws_too_many_requests_error() -> None:
    """Test previewInvitation endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.preview_invitation.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.preview_invitation(
            token="token",
        )
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/invitations/token", None, 1)


def test_a2A_preview_invitation_throws_internal_server_error() -> None:
    """Test previewInvitation endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.preview_invitation.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.preview_invitation(
            token="token",
        )
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "GET", "/v1/a2a/invitations/token", None, 1)


def test_a2A_update_identity() -> None:
    """Test updateIdentity endpoint with WireMock"""
    test_id = "a2a.update_identity.0"
    client = get_client(test_id)
    client.a2a.update_identity()
    verify_request_count(test_id, "PATCH", "/v1/a2a/identity", None, 1)


def test_a2A_update_identity_throws_bad_request_error() -> None:
    """Test updateIdentity endpoint error response (BadRequestError) with WireMock"""
    test_id = "a2a.update_identity.1"
    client = get_client(test_id)
    with pytest.raises(BadRequestError) as exc_info:
        client.a2a.update_identity()
    assert exc_info.value.status_code == 400
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/a2a/identity", None, 1)


def test_a2A_update_identity_throws_unauthorized_error() -> None:
    """Test updateIdentity endpoint error response (UnauthorizedError) with WireMock"""
    test_id = "a2a.update_identity.2"
    client = get_client(test_id)
    with pytest.raises(UnauthorizedError) as exc_info:
        client.a2a.update_identity()
    assert exc_info.value.status_code == 401
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/a2a/identity", None, 1)


def test_a2A_update_identity_throws_forbidden_error() -> None:
    """Test updateIdentity endpoint error response (ForbiddenError) with WireMock"""
    test_id = "a2a.update_identity.3"
    client = get_client(test_id)
    with pytest.raises(ForbiddenError) as exc_info:
        client.a2a.update_identity()
    assert exc_info.value.status_code == 403
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/a2a/identity", None, 1)


def test_a2A_update_identity_throws_too_many_requests_error() -> None:
    """Test updateIdentity endpoint error response (TooManyRequestsError) with WireMock"""
    test_id = "a2a.update_identity.4"
    client = get_client(test_id)
    with pytest.raises(TooManyRequestsError) as exc_info:
        client.a2a.update_identity()
    assert exc_info.value.status_code == 429
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/a2a/identity", None, 1)


def test_a2A_update_identity_throws_internal_server_error() -> None:
    """Test updateIdentity endpoint error response (InternalServerError) with WireMock"""
    test_id = "a2a.update_identity.5"
    client = get_client(test_id)
    with pytest.raises(InternalServerError) as exc_info:
        client.a2a.update_identity()
    assert exc_info.value.status_code == 500
    assert jsonable_encoder(exc_info.value.body) == {
        "type": "type",
        "title": "title",
        "status": 599,
        "code": "code",
        "requestId": "requestId",
    }
    verify_request_count(test_id, "PATCH", "/v1/a2a/identity", None, 1)
