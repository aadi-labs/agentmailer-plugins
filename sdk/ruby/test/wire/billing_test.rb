# frozen_string_literal: true

require_relative "wiremock_test_case"

class BillingWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_billing_get_with_wiremock
    test_id = "billing.get.0"

    result = @client.billing.get(request_options: {
      additional_headers: {
        "X-Test-Id" => "billing.get.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/billing",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/billing/inboxLimit" => 1,
        "/billing/monthlySendLimit" => 1,
        "/billing/customDomainLimit" => 1
      }
    )
  end

  def test_billing_get_throws_bad_request_error_with_wiremock
    test_id = "billing.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.billing.get(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.get.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/billing",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_get_throws_unauthorized_error_with_wiremock
    test_id = "billing.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.billing.get(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.get.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/billing",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_get_throws_forbidden_error_with_wiremock
    test_id = "billing.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.billing.get(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.get.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/billing",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_get_throws_too_many_requests_error_with_wiremock
    test_id = "billing.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.billing.get(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.get.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/billing",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_get_throws_internal_server_error_with_wiremock
    test_id = "billing.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.billing.get(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.get.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/billing",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_checkout_with_wiremock
    test_id = "billing.create_checkout.0"

    @client.billing.create_checkout(request_options: {
      additional_headers: {
        "X-Test-Id" => "billing.create_checkout.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/checkout",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_checkout_throws_bad_request_error_with_wiremock
    test_id = "billing.create_checkout.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.billing.create_checkout(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_checkout.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/checkout",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_checkout_throws_unauthorized_error_with_wiremock
    test_id = "billing.create_checkout.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.billing.create_checkout(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_checkout.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/checkout",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_checkout_throws_forbidden_error_with_wiremock
    test_id = "billing.create_checkout.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.billing.create_checkout(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_checkout.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/checkout",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_checkout_throws_too_many_requests_error_with_wiremock
    test_id = "billing.create_checkout.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.billing.create_checkout(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_checkout.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/checkout",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_checkout_throws_internal_server_error_with_wiremock
    test_id = "billing.create_checkout.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.billing.create_checkout(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_checkout.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/checkout",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_portal_with_wiremock
    test_id = "billing.create_portal.0"

    @client.billing.create_portal(request_options: {
      additional_headers: {
        "X-Test-Id" => "billing.create_portal.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/portal",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_portal_throws_bad_request_error_with_wiremock
    test_id = "billing.create_portal.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.billing.create_portal(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_portal.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/portal",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_portal_throws_unauthorized_error_with_wiremock
    test_id = "billing.create_portal.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.billing.create_portal(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_portal.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/portal",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_portal_throws_forbidden_error_with_wiremock
    test_id = "billing.create_portal.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.billing.create_portal(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_portal.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/portal",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_portal_throws_too_many_requests_error_with_wiremock
    test_id = "billing.create_portal.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.billing.create_portal(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_portal.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/portal",
      query_params: nil,
      expected: 1
    )
  end

  def test_billing_create_portal_throws_internal_server_error_with_wiremock
    test_id = "billing.create_portal.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.billing.create_portal(request_options: {
        additional_headers: {
          "X-Test-Id" => "billing.create_portal.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/billing/portal",
      query_params: nil,
      expected: 1
    )
  end
end
