# frozen_string_literal: true

require_relative "wiremock_test_case"

class SuppressionsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_suppressions_list_with_wiremock
    test_id = "suppressions.list.0"

    @client.suppressions.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "suppressions.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_list_throws_bad_request_error_with_wiremock
    test_id = "suppressions.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.suppressions.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "suppressions.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_list_throws_unauthorized_error_with_wiremock
    test_id = "suppressions.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.suppressions.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "suppressions.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_list_throws_forbidden_error_with_wiremock
    test_id = "suppressions.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.suppressions.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "suppressions.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_list_throws_too_many_requests_error_with_wiremock
    test_id = "suppressions.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.suppressions.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "suppressions.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_list_throws_internal_server_error_with_wiremock
    test_id = "suppressions.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.suppressions.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "suppressions.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_create_with_wiremock
    test_id = "suppressions.create.0"

    @client.suppressions.create(
      email: "email",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "suppressions.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_create_throws_bad_request_error_with_wiremock
    test_id = "suppressions.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.suppressions.create(
        email: "email",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_create_throws_unauthorized_error_with_wiremock
    test_id = "suppressions.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.suppressions.create(
        email: "email",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_create_throws_forbidden_error_with_wiremock
    test_id = "suppressions.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.suppressions.create(
        email: "email",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_create_throws_too_many_requests_error_with_wiremock
    test_id = "suppressions.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.suppressions.create(
        email: "email",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_create_throws_internal_server_error_with_wiremock
    test_id = "suppressions.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.suppressions.create(
        email: "email",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/suppressions",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_delete_with_wiremock
    test_id = "suppressions.delete.0"

    @client.suppressions.delete(
      target: "target",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "suppressions.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/suppressions/target",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_delete_throws_bad_request_error_with_wiremock
    test_id = "suppressions.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.suppressions.delete(
        target: "target",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/suppressions/target",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_delete_throws_unauthorized_error_with_wiremock
    test_id = "suppressions.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.suppressions.delete(
        target: "target",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/suppressions/target",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_delete_throws_forbidden_error_with_wiremock
    test_id = "suppressions.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.suppressions.delete(
        target: "target",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/suppressions/target",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_delete_throws_too_many_requests_error_with_wiremock
    test_id = "suppressions.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.suppressions.delete(
        target: "target",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/suppressions/target",
      query_params: nil,
      expected: 1
    )
  end

  def test_suppressions_delete_throws_internal_server_error_with_wiremock
    test_id = "suppressions.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.suppressions.delete(
        target: "target",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "suppressions.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/suppressions/target",
      query_params: nil,
      expected: 1
    )
  end
end
