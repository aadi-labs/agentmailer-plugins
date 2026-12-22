# frozen_string_literal: true

require_relative "wiremock_test_case"

class MessagesWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_messages_list_with_wiremock
    test_id = "messages.list.0"

    result = @client.messages.list(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.list.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/messages/0/attachments/0/size" => 1
      }
    )
  end

  def test_messages_list_throws_bad_request_error_with_wiremock
    test_id = "messages.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.list.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_list_throws_unauthorized_error_with_wiremock
    test_id = "messages.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.list.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_list_throws_forbidden_error_with_wiremock
    test_id = "messages.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.list.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_list_throws_too_many_requests_error_with_wiremock
    test_id = "messages.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.list.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_list_throws_internal_server_error_with_wiremock
    test_id = "messages.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.list.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_send__with_wiremock
    test_id = "messages.send_.0"

    result = @client.messages.send_(
      inbox_id: "inboxId",
      idempotency_key: "Idempotency-Key",
      to: ["to"],
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.send_.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/send",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/message/attachments/0/size" => 1
      }
    )
  end

  def test_messages_send__throws_bad_request_error_with_wiremock
    test_id = "messages.send_.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.send_(
        inbox_id: "inboxId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.send_.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_send__throws_unauthorized_error_with_wiremock
    test_id = "messages.send_.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.send_(
        inbox_id: "inboxId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.send_.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_send__throws_forbidden_error_with_wiremock
    test_id = "messages.send_.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.send_(
        inbox_id: "inboxId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.send_.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_send__throws_too_many_requests_error_with_wiremock
    test_id = "messages.send_.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.send_(
        inbox_id: "inboxId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.send_.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_send__throws_internal_server_error_with_wiremock
    test_id = "messages.send_.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.send_(
        inbox_id: "inboxId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.send_.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_get_with_wiremock
    test_id = "messages.get.0"

    result = @client.messages.get(
      inbox_id: "inboxId",
      message_id: "messageId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/message/attachments/0/size" => 1
      }
    )
  end

  def test_messages_get_throws_bad_request_error_with_wiremock
    test_id = "messages.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.get(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_get_throws_unauthorized_error_with_wiremock
    test_id = "messages.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.get(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_get_throws_forbidden_error_with_wiremock
    test_id = "messages.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.get(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_get_throws_too_many_requests_error_with_wiremock
    test_id = "messages.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.get(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_get_throws_internal_server_error_with_wiremock
    test_id = "messages.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.get(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_delete_with_wiremock
    test_id = "messages.delete.0"

    @client.messages.delete(
      inbox_id: "inboxId",
      message_id: "messageId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_delete_throws_bad_request_error_with_wiremock
    test_id = "messages.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.delete(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_delete_throws_unauthorized_error_with_wiremock
    test_id = "messages.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.delete(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_delete_throws_forbidden_error_with_wiremock
    test_id = "messages.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.delete(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_delete_throws_too_many_requests_error_with_wiremock
    test_id = "messages.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.delete(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_delete_throws_internal_server_error_with_wiremock
    test_id = "messages.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.delete(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_update_state_with_wiremock
    test_id = "messages.update_state.0"

    result = @client.messages.update_state(
      inbox_id: "inboxId",
      message_id: "messageId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.update_state.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/message/attachments/0/size" => 1
      }
    )
  end

  def test_messages_update_state_throws_bad_request_error_with_wiremock
    test_id = "messages.update_state.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.update_state(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.update_state.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_update_state_throws_unauthorized_error_with_wiremock
    test_id = "messages.update_state.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.update_state(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.update_state.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_update_state_throws_forbidden_error_with_wiremock
    test_id = "messages.update_state.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.update_state(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.update_state.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_update_state_throws_too_many_requests_error_with_wiremock
    test_id = "messages.update_state.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.update_state(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.update_state.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_update_state_throws_internal_server_error_with_wiremock
    test_id = "messages.update_state.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.update_state(
        inbox_id: "inboxId",
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.update_state.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/messages/messageId",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_with_wiremock
    test_id = "messages.reply.0"

    result = @client.messages.reply(
      inbox_id: "inboxId",
      message_id: "messageId",
      idempotency_key: "Idempotency-Key",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.reply.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/message/attachments/0/size" => 1
      }
    )
  end

  def test_messages_reply_throws_bad_request_error_with_wiremock
    test_id = "messages.reply.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.reply(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_throws_unauthorized_error_with_wiremock
    test_id = "messages.reply.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.reply(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_throws_forbidden_error_with_wiremock
    test_id = "messages.reply.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.reply(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_throws_too_many_requests_error_with_wiremock
    test_id = "messages.reply.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.reply(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_throws_internal_server_error_with_wiremock
    test_id = "messages.reply.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.reply(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_all_with_wiremock
    test_id = "messages.reply_all.0"

    result = @client.messages.reply_all(
      inbox_id: "inboxId",
      message_id: "messageId",
      idempotency_key: "Idempotency-Key",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.reply_all.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply-all",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/message/attachments/0/size" => 1
      }
    )
  end

  def test_messages_reply_all_throws_bad_request_error_with_wiremock
    test_id = "messages.reply_all.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.reply_all(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply_all.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply-all",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_all_throws_unauthorized_error_with_wiremock
    test_id = "messages.reply_all.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.reply_all(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply_all.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply-all",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_all_throws_forbidden_error_with_wiremock
    test_id = "messages.reply_all.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.reply_all(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply_all.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply-all",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_all_throws_too_many_requests_error_with_wiremock
    test_id = "messages.reply_all.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.reply_all(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply_all.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply-all",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_reply_all_throws_internal_server_error_with_wiremock
    test_id = "messages.reply_all.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.reply_all(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.reply_all.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/reply-all",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_forward_with_wiremock
    test_id = "messages.forward.0"

    result = @client.messages.forward(
      inbox_id: "inboxId",
      message_id: "messageId",
      idempotency_key: "Idempotency-Key",
      to: ["to"],
      request_options: {
        additional_headers: {
          "X-Test-Id" => "messages.forward.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/forward",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/message/attachments/0/size" => 1
      }
    )
  end

  def test_messages_forward_throws_bad_request_error_with_wiremock
    test_id = "messages.forward.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.forward(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.forward.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/forward",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_forward_throws_unauthorized_error_with_wiremock
    test_id = "messages.forward.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.messages.forward(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.forward.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/forward",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_forward_throws_forbidden_error_with_wiremock
    test_id = "messages.forward.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.messages.forward(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.forward.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/forward",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_forward_throws_too_many_requests_error_with_wiremock
    test_id = "messages.forward.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.messages.forward(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.forward.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/forward",
      query_params: nil,
      expected: 1
    )
  end

  def test_messages_forward_throws_internal_server_error_with_wiremock
    test_id = "messages.forward.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.messages.forward(
        inbox_id: "inboxId",
        message_id: "messageId",
        idempotency_key: "idempotencyKey",
        to: %w[to to],
        request_options: {
          additional_headers: {
            "X-Test-Id" => "messages.forward.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/messages/messageId/forward",
      query_params: nil,
      expected: 1
    )
  end
end
