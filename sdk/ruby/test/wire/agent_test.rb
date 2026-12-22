# frozen_string_literal: true

require_relative "wiremock_test_case"

class AgentWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_agent_bootstrap_with_wiremock
    test_id = "agent.bootstrap.0"

    result = @client.agent.bootstrap(
      idempotency_key: "Idempotency-Key",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "agent.bootstrap.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/bootstrap",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/limits/messagesPerDay" => 1,
        "/limits/recipientsPerMessage" => 1,
        "/limits/attachmentBytes" => 1
      }
    )
  end

  def test_agent_bootstrap_throws_bad_request_error_with_wiremock
    test_id = "agent.bootstrap.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.agent.bootstrap(
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.bootstrap.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/bootstrap",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_bootstrap_throws_unauthorized_error_with_wiremock
    test_id = "agent.bootstrap.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.agent.bootstrap(
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.bootstrap.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/bootstrap",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_bootstrap_throws_forbidden_error_with_wiremock
    test_id = "agent.bootstrap.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.agent.bootstrap(
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.bootstrap.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/bootstrap",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_bootstrap_throws_too_many_requests_error_with_wiremock
    test_id = "agent.bootstrap.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.agent.bootstrap(
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.bootstrap.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/bootstrap",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_bootstrap_throws_internal_server_error_with_wiremock
    test_id = "agent.bootstrap.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.agent.bootstrap(
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.bootstrap.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/bootstrap",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_sign_up_with_wiremock
    test_id = "agent.sign_up.0"

    @client.agent.sign_up(
      human_email: "human_email",
      username: "username",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "agent.sign_up.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/sign-up",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_sign_up_throws_bad_request_error_with_wiremock
    test_id = "agent.sign_up.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.agent.sign_up(
        human_email: "human_email",
        username: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.sign_up.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/sign-up",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_sign_up_throws_unauthorized_error_with_wiremock
    test_id = "agent.sign_up.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.agent.sign_up(
        human_email: "human_email",
        username: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.sign_up.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/sign-up",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_sign_up_throws_forbidden_error_with_wiremock
    test_id = "agent.sign_up.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.agent.sign_up(
        human_email: "human_email",
        username: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.sign_up.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/sign-up",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_sign_up_throws_too_many_requests_error_with_wiremock
    test_id = "agent.sign_up.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.agent.sign_up(
        human_email: "human_email",
        username: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.sign_up.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/sign-up",
      query_params: nil,
      expected: 1
    )
  end

  def test_agent_sign_up_throws_internal_server_error_with_wiremock
    test_id = "agent.sign_up.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.agent.sign_up(
        human_email: "human_email",
        username: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "agent.sign_up.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/agent/sign-up",
      query_params: nil,
      expected: 1
    )
  end
end
