# frozen_string_literal: true

require_relative "wiremock_test_case"

class WebhooksWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_webhooks_list_with_wiremock
    test_id = "webhooks.list.0"

    @client.webhooks.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "webhooks.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_list_throws_bad_request_error_with_wiremock
    test_id = "webhooks.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_list_throws_unauthorized_error_with_wiremock
    test_id = "webhooks.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.webhooks.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_list_throws_forbidden_error_with_wiremock
    test_id = "webhooks.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.webhooks.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_list_throws_too_many_requests_error_with_wiremock
    test_id = "webhooks.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_list_throws_internal_server_error_with_wiremock
    test_id = "webhooks.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.webhooks.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_create_with_wiremock
    test_id = "webhooks.create.0"

    @client.webhooks.create(
      url: "url",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_create_throws_bad_request_error_with_wiremock
    test_id = "webhooks.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.create(
        url: "url",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_create_throws_unauthorized_error_with_wiremock
    test_id = "webhooks.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.webhooks.create(
        url: "url",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_create_throws_forbidden_error_with_wiremock
    test_id = "webhooks.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.webhooks.create(
        url: "url",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_create_throws_too_many_requests_error_with_wiremock
    test_id = "webhooks.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.create(
        url: "url",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_create_throws_internal_server_error_with_wiremock
    test_id = "webhooks.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.webhooks.create(
        url: "url",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_get_with_wiremock
    test_id = "webhooks.get.0"

    @client.webhooks.get(
      webhook_id: "webhookId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_get_throws_bad_request_error_with_wiremock
    test_id = "webhooks.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.get(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_get_throws_unauthorized_error_with_wiremock
    test_id = "webhooks.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.webhooks.get(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_get_throws_forbidden_error_with_wiremock
    test_id = "webhooks.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.webhooks.get(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_get_throws_too_many_requests_error_with_wiremock
    test_id = "webhooks.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.get(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_get_throws_internal_server_error_with_wiremock
    test_id = "webhooks.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.webhooks.get(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_delete_with_wiremock
    test_id = "webhooks.delete.0"

    @client.webhooks.delete(
      webhook_id: "webhookId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_delete_throws_bad_request_error_with_wiremock
    test_id = "webhooks.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.delete(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_delete_throws_unauthorized_error_with_wiremock
    test_id = "webhooks.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.webhooks.delete(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_delete_throws_forbidden_error_with_wiremock
    test_id = "webhooks.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.webhooks.delete(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_delete_throws_too_many_requests_error_with_wiremock
    test_id = "webhooks.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.delete(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_delete_throws_internal_server_error_with_wiremock
    test_id = "webhooks.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.webhooks.delete(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_update_with_wiremock
    test_id = "webhooks.update.0"

    @client.webhooks.update(
      webhook_id: "webhookId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_update_throws_bad_request_error_with_wiremock
    test_id = "webhooks.update.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.update(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.update.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_update_throws_unauthorized_error_with_wiremock
    test_id = "webhooks.update.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.webhooks.update(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.update.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_update_throws_forbidden_error_with_wiremock
    test_id = "webhooks.update.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.webhooks.update(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.update.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_update_throws_too_many_requests_error_with_wiremock
    test_id = "webhooks.update.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.update(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.update.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_update_throws_internal_server_error_with_wiremock
    test_id = "webhooks.update.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.webhooks.update(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.update.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/webhooks/webhookId",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_rotate_secret_with_wiremock
    test_id = "webhooks.rotate_secret.0"

    @client.webhooks.rotate_secret(
      webhook_id: "webhookId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.rotate_secret.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/rotate-secret",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_rotate_secret_throws_bad_request_error_with_wiremock
    test_id = "webhooks.rotate_secret.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.rotate_secret(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.rotate_secret.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/rotate-secret",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_rotate_secret_throws_unauthorized_error_with_wiremock
    test_id = "webhooks.rotate_secret.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.webhooks.rotate_secret(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.rotate_secret.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/rotate-secret",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_rotate_secret_throws_forbidden_error_with_wiremock
    test_id = "webhooks.rotate_secret.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.webhooks.rotate_secret(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.rotate_secret.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/rotate-secret",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_rotate_secret_throws_too_many_requests_error_with_wiremock
    test_id = "webhooks.rotate_secret.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.rotate_secret(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.rotate_secret.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/rotate-secret",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_rotate_secret_throws_internal_server_error_with_wiremock
    test_id = "webhooks.rotate_secret.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.webhooks.rotate_secret(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.rotate_secret.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/rotate-secret",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_test_with_wiremock
    test_id = "webhooks.test.0"

    @client.webhooks.test(
      webhook_id: "webhookId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "webhooks.test.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/test",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_test_throws_bad_request_error_with_wiremock
    test_id = "webhooks.test.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.test(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.test.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/test",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_test_throws_unauthorized_error_with_wiremock
    test_id = "webhooks.test.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.webhooks.test(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.test.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/test",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_test_throws_forbidden_error_with_wiremock
    test_id = "webhooks.test.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.webhooks.test(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.test.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/test",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_test_throws_too_many_requests_error_with_wiremock
    test_id = "webhooks.test.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.webhooks.test(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.test.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/test",
      query_params: nil,
      expected: 1
    )
  end

  def test_webhooks_test_throws_internal_server_error_with_wiremock
    test_id = "webhooks.test.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.webhooks.test(
        webhook_id: "webhookId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "webhooks.test.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/webhooks/webhookId/test",
      query_params: nil,
      expected: 1
    )
  end
end
