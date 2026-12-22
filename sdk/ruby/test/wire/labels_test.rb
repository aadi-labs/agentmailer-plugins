# frozen_string_literal: true

require_relative "wiremock_test_case"

class LabelsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_labels_list_with_wiremock
    test_id = "labels.list.0"

    @client.labels.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "labels.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_list_throws_bad_request_error_with_wiremock
    test_id = "labels.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_list_throws_unauthorized_error_with_wiremock
    test_id = "labels.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_list_throws_forbidden_error_with_wiremock
    test_id = "labels.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_list_throws_too_many_requests_error_with_wiremock
    test_id = "labels.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_list_throws_internal_server_error_with_wiremock
    test_id = "labels.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_create_with_wiremock
    test_id = "labels.create.0"

    @client.labels.create(
      pod_id: "podId",
      name: "name",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_create_throws_bad_request_error_with_wiremock
    test_id = "labels.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.create(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_create_throws_unauthorized_error_with_wiremock
    test_id = "labels.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.labels.create(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_create_throws_forbidden_error_with_wiremock
    test_id = "labels.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.labels.create(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_create_throws_too_many_requests_error_with_wiremock
    test_id = "labels.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.create(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_create_throws_internal_server_error_with_wiremock
    test_id = "labels.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.labels.create(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_delete_with_wiremock
    test_id = "labels.delete.0"

    @client.labels.delete(
      label_id: "labelId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/labels/labelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_delete_throws_bad_request_error_with_wiremock
    test_id = "labels.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.delete(
        label_id: "labelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/labels/labelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_delete_throws_unauthorized_error_with_wiremock
    test_id = "labels.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.labels.delete(
        label_id: "labelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/labels/labelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_delete_throws_forbidden_error_with_wiremock
    test_id = "labels.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.labels.delete(
        label_id: "labelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/labels/labelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_delete_throws_too_many_requests_error_with_wiremock
    test_id = "labels.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.delete(
        label_id: "labelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/labels/labelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_delete_throws_internal_server_error_with_wiremock
    test_id = "labels.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.labels.delete(
        label_id: "labelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/labels/labelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_message_with_wiremock
    test_id = "labels.update_message.0"

    @client.labels.update_message(
      message_id: "messageId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.update_message.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/messages/messageId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_message_throws_bad_request_error_with_wiremock
    test_id = "labels.update_message.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.update_message(
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_message.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/messages/messageId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_message_throws_unauthorized_error_with_wiremock
    test_id = "labels.update_message.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.labels.update_message(
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_message.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/messages/messageId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_message_throws_forbidden_error_with_wiremock
    test_id = "labels.update_message.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.labels.update_message(
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_message.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/messages/messageId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_message_throws_too_many_requests_error_with_wiremock
    test_id = "labels.update_message.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.update_message(
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_message.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/messages/messageId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_message_throws_internal_server_error_with_wiremock
    test_id = "labels.update_message.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.labels.update_message(
        message_id: "messageId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_message.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/messages/messageId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_thread_with_wiremock
    test_id = "labels.update_thread.0"

    @client.labels.update_thread(
      thread_id: "threadId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "labels.update_thread.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/threads/threadId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_thread_throws_bad_request_error_with_wiremock
    test_id = "labels.update_thread.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.update_thread(
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_thread.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/threads/threadId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_thread_throws_unauthorized_error_with_wiremock
    test_id = "labels.update_thread.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.labels.update_thread(
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_thread.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/threads/threadId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_thread_throws_forbidden_error_with_wiremock
    test_id = "labels.update_thread.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.labels.update_thread(
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_thread.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/threads/threadId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_thread_throws_too_many_requests_error_with_wiremock
    test_id = "labels.update_thread.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.labels.update_thread(
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_thread.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/threads/threadId/labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_labels_update_thread_throws_internal_server_error_with_wiremock
    test_id = "labels.update_thread.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.labels.update_thread(
        thread_id: "threadId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "labels.update_thread.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/threads/threadId/labels",
      query_params: nil,
      expected: 1
    )
  end
end
