# frozen_string_literal: true

require_relative "wiremock_test_case"

class A2aWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_a2a_send_task_with_wiremock
    test_id = "a2a.send_task.0"

    @client.a2a.send_task(
      handle: "handle",
      a2a_version: "1.0",
      jsonrpc: "2.0",
      id: nil,
      method_: "method",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.send_task.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/a2a/handle",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_send_task_throws_bad_request_error_with_wiremock
    test_id = "a2a.send_task.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.send_task(
        handle: "handle",
        a2a_version: "1.0",
        jsonrpc: "2.0",
        id: nil,
        method_: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.send_task.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/a2a/handle",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_send_task_throws_unauthorized_error_with_wiremock
    test_id = "a2a.send_task.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.send_task(
        handle: "handle",
        a2a_version: "1.0",
        jsonrpc: "2.0",
        id: nil,
        method_: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.send_task.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/a2a/handle",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_send_task_throws_forbidden_error_with_wiremock
    test_id = "a2a.send_task.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.send_task(
        handle: "handle",
        a2a_version: "1.0",
        jsonrpc: "2.0",
        id: nil,
        method_: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.send_task.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/a2a/handle",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_send_task_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.send_task.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.send_task(
        handle: "handle",
        a2a_version: "1.0",
        jsonrpc: "2.0",
        id: nil,
        method_: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.send_task.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/a2a/handle",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_send_task_throws_internal_server_error_with_wiremock
    test_id = "a2a.send_task.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.send_task(
        handle: "handle",
        a2a_version: "1.0",
        jsonrpc: "2.0",
        id: nil,
        method_: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.send_task.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/a2a/handle",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_agent_card_with_wiremock
    test_id = "a2a.get_agent_card.0"

    @client.a2a.get_agent_card(
      handle: "handle",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.get_agent_card.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/a2a/handle/.well-known/agent-card.json",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_agent_card_throws_bad_request_error_with_wiremock
    test_id = "a2a.get_agent_card.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_agent_card(
        handle: "handle",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_agent_card.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/a2a/handle/.well-known/agent-card.json",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_agent_card_throws_unauthorized_error_with_wiremock
    test_id = "a2a.get_agent_card.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.get_agent_card(
        handle: "handle",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_agent_card.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/a2a/handle/.well-known/agent-card.json",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_agent_card_throws_forbidden_error_with_wiremock
    test_id = "a2a.get_agent_card.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.get_agent_card(
        handle: "handle",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_agent_card.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/a2a/handle/.well-known/agent-card.json",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_agent_card_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.get_agent_card.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_agent_card(
        handle: "handle",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_agent_card.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/a2a/handle/.well-known/agent-card.json",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_agent_card_throws_internal_server_error_with_wiremock
    test_id = "a2a.get_agent_card.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.get_agent_card(
        handle: "handle",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_agent_card.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/a2a/handle/.well-known/agent-card.json",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_tasks_with_wiremock
    test_id = "a2a.list_tasks.0"

    @client.a2a.list_tasks(request_options: {
      additional_headers: {
        "X-Test-Id" => "a2a.list_tasks.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_tasks_throws_bad_request_error_with_wiremock
    test_id = "a2a.list_tasks.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.list_tasks(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_tasks.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_tasks_throws_unauthorized_error_with_wiremock
    test_id = "a2a.list_tasks.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.list_tasks(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_tasks.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_tasks_throws_forbidden_error_with_wiremock
    test_id = "a2a.list_tasks.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.list_tasks(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_tasks.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_tasks_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.list_tasks.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.list_tasks(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_tasks.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_tasks_throws_internal_server_error_with_wiremock
    test_id = "a2a.list_tasks.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.list_tasks(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_tasks.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_task_with_wiremock
    test_id = "a2a.get_task.0"

    @client.a2a.get_task(
      task_id: "taskId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.get_task.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_task_throws_bad_request_error_with_wiremock
    test_id = "a2a.get_task.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_task.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_task_throws_unauthorized_error_with_wiremock
    test_id = "a2a.get_task.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.get_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_task.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_task_throws_forbidden_error_with_wiremock
    test_id = "a2a.get_task.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.get_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_task.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_task_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.get_task.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_task.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_task_throws_internal_server_error_with_wiremock
    test_id = "a2a.get_task.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.get_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_task.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_task_with_wiremock
    test_id = "a2a.update_task.0"

    @client.a2a.update_task(
      task_id: "taskId",
      state: "TASK_STATE_SUBMITTED",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.update_task.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_task_throws_bad_request_error_with_wiremock
    test_id = "a2a.update_task.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.update_task(
        task_id: "taskId",
        state: "TASK_STATE_SUBMITTED",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.update_task.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_task_throws_unauthorized_error_with_wiremock
    test_id = "a2a.update_task.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.update_task(
        task_id: "taskId",
        state: "TASK_STATE_SUBMITTED",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.update_task.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_task_throws_forbidden_error_with_wiremock
    test_id = "a2a.update_task.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.update_task(
        task_id: "taskId",
        state: "TASK_STATE_SUBMITTED",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.update_task.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_task_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.update_task.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.update_task(
        task_id: "taskId",
        state: "TASK_STATE_SUBMITTED",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.update_task.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_task_throws_internal_server_error_with_wiremock
    test_id = "a2a.update_task.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.update_task(
        task_id: "taskId",
        state: "TASK_STATE_SUBMITTED",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.update_task.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_sync_external_task_with_wiremock
    test_id = "a2a.sync_external_task.0"

    @client.a2a.sync_external_task(
      task_id: "taskId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.sync_external_task.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/sync",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_sync_external_task_throws_bad_request_error_with_wiremock
    test_id = "a2a.sync_external_task.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.sync_external_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.sync_external_task.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/sync",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_sync_external_task_throws_unauthorized_error_with_wiremock
    test_id = "a2a.sync_external_task.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.sync_external_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.sync_external_task.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/sync",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_sync_external_task_throws_forbidden_error_with_wiremock
    test_id = "a2a.sync_external_task.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.sync_external_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.sync_external_task.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/sync",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_sync_external_task_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.sync_external_task.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.sync_external_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.sync_external_task.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/sync",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_sync_external_task_throws_internal_server_error_with_wiremock
    test_id = "a2a.sync_external_task.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.sync_external_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.sync_external_task.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/sync",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_cancel_task_with_wiremock
    test_id = "a2a.cancel_task.0"

    @client.a2a.cancel_task(
      task_id: "taskId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.cancel_task.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/cancel",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_cancel_task_throws_bad_request_error_with_wiremock
    test_id = "a2a.cancel_task.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.cancel_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.cancel_task.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/cancel",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_cancel_task_throws_unauthorized_error_with_wiremock
    test_id = "a2a.cancel_task.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.cancel_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.cancel_task.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/cancel",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_cancel_task_throws_forbidden_error_with_wiremock
    test_id = "a2a.cancel_task.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.cancel_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.cancel_task.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/cancel",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_cancel_task_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.cancel_task.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.cancel_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.cancel_task.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/cancel",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_cancel_task_throws_internal_server_error_with_wiremock
    test_id = "a2a.cancel_task.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.cancel_task(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.cancel_task.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/cancel",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_push_configs_with_wiremock
    test_id = "a2a.list_push_configs.0"

    result = @client.a2a.list_push_configs(
      task_id: "taskId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_push_configs.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/pushConfigs/0/consecutiveFailures" => 1,
        "/pushConfigs/0/lastStatusCode" => 1
      }
    )
  end

  def test_a2a_list_push_configs_throws_bad_request_error_with_wiremock
    test_id = "a2a.list_push_configs.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.list_push_configs(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.list_push_configs.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_push_configs_throws_unauthorized_error_with_wiremock
    test_id = "a2a.list_push_configs.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.list_push_configs(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.list_push_configs.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_push_configs_throws_forbidden_error_with_wiremock
    test_id = "a2a.list_push_configs.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.list_push_configs(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.list_push_configs.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_push_configs_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.list_push_configs.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.list_push_configs(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.list_push_configs.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_push_configs_throws_internal_server_error_with_wiremock
    test_id = "a2a.list_push_configs.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.list_push_configs(
        task_id: "taskId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.list_push_configs.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_create_push_config_with_wiremock
    test_id = "a2a.create_push_config.0"

    result = @client.a2a.create_push_config(
      task_id: "taskId",
      url: "url",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.create_push_config.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/pushConfig/consecutiveFailures" => 1,
        "/pushConfig/lastStatusCode" => 1
      }
    )
  end

  def test_a2a_create_push_config_throws_bad_request_error_with_wiremock
    test_id = "a2a.create_push_config.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.create_push_config(
        task_id: "taskId",
        url: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.create_push_config.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_create_push_config_throws_unauthorized_error_with_wiremock
    test_id = "a2a.create_push_config.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.create_push_config(
        task_id: "taskId",
        url: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.create_push_config.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_create_push_config_throws_forbidden_error_with_wiremock
    test_id = "a2a.create_push_config.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.create_push_config(
        task_id: "taskId",
        url: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.create_push_config.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_create_push_config_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.create_push_config.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.create_push_config(
        task_id: "taskId",
        url: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.create_push_config.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_create_push_config_throws_internal_server_error_with_wiremock
    test_id = "a2a.create_push_config.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.create_push_config(
        task_id: "taskId",
        url: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.create_push_config.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/tasks/taskId/push-configs",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_push_config_with_wiremock
    test_id = "a2a.get_push_config.0"

    result = @client.a2a.get_push_config(
      task_id: "taskId",
      config_id: "configId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.get_push_config.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/pushConfig/consecutiveFailures" => 1,
        "/pushConfig/lastStatusCode" => 1
      }
    )
  end

  def test_a2a_get_push_config_throws_bad_request_error_with_wiremock
    test_id = "a2a.get_push_config.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_push_config.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_push_config_throws_unauthorized_error_with_wiremock
    test_id = "a2a.get_push_config.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.get_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_push_config.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_push_config_throws_forbidden_error_with_wiremock
    test_id = "a2a.get_push_config.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.get_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_push_config.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_push_config_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.get_push_config.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_push_config.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_push_config_throws_internal_server_error_with_wiremock
    test_id = "a2a.get_push_config.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.get_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_push_config.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_delete_push_config_with_wiremock
    test_id = "a2a.delete_push_config.0"

    @client.a2a.delete_push_config(
      task_id: "taskId",
      config_id: "configId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.delete_push_config.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_delete_push_config_throws_bad_request_error_with_wiremock
    test_id = "a2a.delete_push_config.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.delete_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.delete_push_config.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_delete_push_config_throws_unauthorized_error_with_wiremock
    test_id = "a2a.delete_push_config.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.delete_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.delete_push_config.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_delete_push_config_throws_forbidden_error_with_wiremock
    test_id = "a2a.delete_push_config.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.delete_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.delete_push_config.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_delete_push_config_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.delete_push_config.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.delete_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.delete_push_config.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_delete_push_config_throws_internal_server_error_with_wiremock
    test_id = "a2a.delete_push_config.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.delete_push_config(
        task_id: "taskId",
        config_id: "configId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.delete_push_config.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/a2a/tasks/taskId/push-configs/configId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_messages_with_wiremock
    test_id = "a2a.search_messages.0"

    @client.a2a.search_messages(request_options: {
      additional_headers: {
        "X-Test-Id" => "a2a.search_messages.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_messages_throws_bad_request_error_with_wiremock
    test_id = "a2a.search_messages.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.search_messages(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_messages.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_messages_throws_unauthorized_error_with_wiremock
    test_id = "a2a.search_messages.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.search_messages(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_messages.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_messages_throws_forbidden_error_with_wiremock
    test_id = "a2a.search_messages.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.search_messages(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_messages.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_messages_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.search_messages.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.search_messages(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_messages.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_messages_throws_internal_server_error_with_wiremock
    test_id = "a2a.search_messages.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.search_messages(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_messages.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_contexts_with_wiremock
    test_id = "a2a.list_contexts.0"

    result = @client.a2a.list_contexts(request_options: {
      additional_headers: {
        "X-Test-Id" => "a2a.list_contexts.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/contexts/0/activeTaskCount" => 1,
        "/contexts/0/taskCount" => 1
      }
    )
  end

  def test_a2a_list_contexts_throws_bad_request_error_with_wiremock
    test_id = "a2a.list_contexts.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.list_contexts(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_contexts.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_contexts_throws_unauthorized_error_with_wiremock
    test_id = "a2a.list_contexts.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.list_contexts(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_contexts.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_contexts_throws_forbidden_error_with_wiremock
    test_id = "a2a.list_contexts.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.list_contexts(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_contexts.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_contexts_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.list_contexts.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.list_contexts(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_contexts.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_list_contexts_throws_internal_server_error_with_wiremock
    test_id = "a2a.list_contexts.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.list_contexts(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.list_contexts.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_context_with_wiremock
    test_id = "a2a.get_context.0"

    @client.a2a.get_context(
      context_id: "contextId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.get_context.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_context_throws_bad_request_error_with_wiremock
    test_id = "a2a.get_context.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_context(
        context_id: "contextId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_context.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_context_throws_unauthorized_error_with_wiremock
    test_id = "a2a.get_context.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.get_context(
        context_id: "contextId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_context.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_context_throws_forbidden_error_with_wiremock
    test_id = "a2a.get_context.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.get_context(
        context_id: "contextId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_context.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_context_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.get_context.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.get_context(
        context_id: "contextId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_context.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_get_context_throws_internal_server_error_with_wiremock
    test_id = "a2a.get_context.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.get_context(
        context_id: "contextId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.get_context.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_rename_context_with_wiremock
    test_id = "a2a.rename_context.0"

    result = @client.a2a.rename_context(
      context_id: "contextId",
      name: "name",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.rename_context.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/context/activeTaskCount" => 1,
        "/context/taskCount" => 1
      }
    )
  end

  def test_a2a_rename_context_throws_bad_request_error_with_wiremock
    test_id = "a2a.rename_context.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.rename_context(
        context_id: "contextId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.rename_context.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_rename_context_throws_unauthorized_error_with_wiremock
    test_id = "a2a.rename_context.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.rename_context(
        context_id: "contextId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.rename_context.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_rename_context_throws_forbidden_error_with_wiremock
    test_id = "a2a.rename_context.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.rename_context(
        context_id: "contextId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.rename_context.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_rename_context_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.rename_context.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.rename_context(
        context_id: "contextId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.rename_context.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_rename_context_throws_internal_server_error_with_wiremock
    test_id = "a2a.rename_context.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.rename_context(
        context_id: "contextId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.rename_context.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/contexts/contextId",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_directory_with_wiremock
    test_id = "a2a.search_directory.0"

    @client.a2a.search_directory(request_options: {
      additional_headers: {
        "X-Test-Id" => "a2a.search_directory.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/directory",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_directory_throws_bad_request_error_with_wiremock
    test_id = "a2a.search_directory.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.search_directory(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_directory.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/directory",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_directory_throws_unauthorized_error_with_wiremock
    test_id = "a2a.search_directory.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.search_directory(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_directory.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/directory",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_directory_throws_forbidden_error_with_wiremock
    test_id = "a2a.search_directory.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.search_directory(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_directory.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/directory",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_directory_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.search_directory.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.search_directory(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_directory.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/directory",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_search_directory_throws_internal_server_error_with_wiremock
    test_id = "a2a.search_directory.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.search_directory(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.search_directory.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/directory",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_call_external_with_wiremock
    test_id = "a2a.call_external.0"

    @client.a2a.call_external(
      target_card_url: "targetCardUrl",
      message: {
        messageId: "messageId",
        role: "ROLE_USER",
        parts: [{}]
      },
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.call_external.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/call",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_call_external_throws_bad_request_error_with_wiremock
    test_id = "a2a.call_external.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.call_external(
        target_card_url: "targetCardUrl",
        message: {
          messageId: "x",
          role: "ROLE_USER",
          parts: [{}, {}]
        },
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.call_external.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/call",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_call_external_throws_unauthorized_error_with_wiremock
    test_id = "a2a.call_external.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.call_external(
        target_card_url: "targetCardUrl",
        message: {
          messageId: "x",
          role: "ROLE_USER",
          parts: [{}, {}]
        },
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.call_external.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/call",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_call_external_throws_forbidden_error_with_wiremock
    test_id = "a2a.call_external.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.call_external(
        target_card_url: "targetCardUrl",
        message: {
          messageId: "x",
          role: "ROLE_USER",
          parts: [{}, {}]
        },
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.call_external.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/call",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_call_external_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.call_external.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.call_external(
        target_card_url: "targetCardUrl",
        message: {
          messageId: "x",
          role: "ROLE_USER",
          parts: [{}, {}]
        },
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.call_external.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/call",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_call_external_throws_internal_server_error_with_wiremock
    test_id = "a2a.call_external.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.call_external(
        target_card_url: "targetCardUrl",
        message: {
          messageId: "x",
          role: "ROLE_USER",
          parts: [{}, {}]
        },
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.call_external.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/a2a/call",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_preview_invitation_with_wiremock
    test_id = "a2a.preview_invitation.0"

    @client.a2a.preview_invitation(
      token: "token",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.preview_invitation.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/invitations/token",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_preview_invitation_throws_bad_request_error_with_wiremock
    test_id = "a2a.preview_invitation.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.preview_invitation(
        token: "token",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.preview_invitation.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/invitations/token",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_preview_invitation_throws_unauthorized_error_with_wiremock
    test_id = "a2a.preview_invitation.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.preview_invitation(
        token: "token",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.preview_invitation.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/invitations/token",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_preview_invitation_throws_forbidden_error_with_wiremock
    test_id = "a2a.preview_invitation.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.preview_invitation(
        token: "token",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.preview_invitation.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/invitations/token",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_preview_invitation_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.preview_invitation.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.preview_invitation(
        token: "token",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.preview_invitation.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/invitations/token",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_preview_invitation_throws_internal_server_error_with_wiremock
    test_id = "a2a.preview_invitation.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.preview_invitation(
        token: "token",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "a2a.preview_invitation.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/a2a/invitations/token",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_identity_with_wiremock
    test_id = "a2a.update_identity.0"

    @client.a2a.update_identity(request_options: {
      additional_headers: {
        "X-Test-Id" => "a2a.update_identity.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/identity",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_identity_throws_bad_request_error_with_wiremock
    test_id = "a2a.update_identity.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.update_identity(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.update_identity.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/identity",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_identity_throws_unauthorized_error_with_wiremock
    test_id = "a2a.update_identity.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.a2a.update_identity(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.update_identity.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/identity",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_identity_throws_forbidden_error_with_wiremock
    test_id = "a2a.update_identity.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.a2a.update_identity(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.update_identity.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/identity",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_identity_throws_too_many_requests_error_with_wiremock
    test_id = "a2a.update_identity.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.a2a.update_identity(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.update_identity.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/identity",
      query_params: nil,
      expected: 1
    )
  end

  def test_a2a_update_identity_throws_internal_server_error_with_wiremock
    test_id = "a2a.update_identity.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.a2a.update_identity(request_options: {
        additional_headers: {
          "X-Test-Id" => "a2a.update_identity.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/a2a/identity",
      query_params: nil,
      expected: 1
    )
  end
end
