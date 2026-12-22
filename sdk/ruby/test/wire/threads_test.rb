# frozen_string_literal: true

require_relative "wiremock_test_case"

class ThreadsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_threads_list_with_wiremock
    test_id = "threads.list.0"

    result = @client.threads.list(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "threads.list.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/threads/0/messageCount" => 1,
        "/threads/0/unreadCount" => 1,
        "/threads/0/linkedA2AContexts/0/activeTaskCount" => 1
      }
    )
  end

  def test_threads_list_throws_bad_request_error_with_wiremock
    test_id = "threads.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.threads.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.list.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_list_throws_unauthorized_error_with_wiremock
    test_id = "threads.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.threads.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.list.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_list_throws_forbidden_error_with_wiremock
    test_id = "threads.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.threads.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.list.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_list_throws_too_many_requests_error_with_wiremock
    test_id = "threads.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.threads.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.list.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_list_throws_internal_server_error_with_wiremock
    test_id = "threads.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.threads.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.list.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_get_with_wiremock
    test_id = "threads.get.0"

    result = @client.threads.get(
      inbox_id: "inboxId",
      thread_id: "threadId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "threads.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/thread/messageCount" => 1,
        "/thread/unreadCount" => 1,
        "/thread/linkedA2AContexts/0/activeTaskCount" => 1,
        "/messages/0/attachments/0/size" => 1
      }
    )
  end

  def test_threads_get_throws_bad_request_error_with_wiremock
    test_id = "threads.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.threads.get(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_get_throws_unauthorized_error_with_wiremock
    test_id = "threads.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.threads.get(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_get_throws_forbidden_error_with_wiremock
    test_id = "threads.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.threads.get(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_get_throws_too_many_requests_error_with_wiremock
    test_id = "threads.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.threads.get(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_get_throws_internal_server_error_with_wiremock
    test_id = "threads.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.threads.get(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_update_state_with_wiremock
    test_id = "threads.update_state.0"

    result = @client.threads.update_state(
      inbox_id: "inboxId",
      thread_id: "threadId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "threads.update_state.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/thread/messageCount" => 1,
        "/thread/unreadCount" => 1,
        "/thread/linkedA2AContexts/0/activeTaskCount" => 1,
        "/updatedCount" => 1
      }
    )
  end

  def test_threads_update_state_throws_bad_request_error_with_wiremock
    test_id = "threads.update_state.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.threads.update_state(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.update_state.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_update_state_throws_unauthorized_error_with_wiremock
    test_id = "threads.update_state.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.threads.update_state(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.update_state.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_update_state_throws_forbidden_error_with_wiremock
    test_id = "threads.update_state.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.threads.update_state(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.update_state.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_update_state_throws_too_many_requests_error_with_wiremock
    test_id = "threads.update_state.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.threads.update_state(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.update_state.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end

  def test_threads_update_state_throws_internal_server_error_with_wiremock
    test_id = "threads.update_state.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.threads.update_state(
        inbox_id: "inboxId",
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "threads.update_state.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/threads/threadId",
      query_params: nil,
      expected: 1
    )
  end
end
