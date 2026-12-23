# frozen_string_literal: true

require_relative "wiremock_test_case"

class DeliverabilityWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_deliverability_summary_with_wiremock
    test_id = "deliverability.summary.0"

    result = @client.deliverability.summary(request_options: {
      additional_headers: {
        "X-Test-Id" => "deliverability.summary.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/deliverability",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/rates/deliveryRate" => 1.1,
        "/rates/bounceRate" => 1.1,
        "/rates/complaintRate" => 1.1,
        "/totals/outboundSent" => 1,
        "/totals/outboundDelivered" => 1,
        "/totals/bounced" => 1,
        "/totals/hardBounced" => 1,
        "/totals/softBounced" => 1,
        "/totals/complained" => 1,
        "/totals/rejected" => 1,
        "/totals/suppressedCount" => 1,
        "/domains/0/totalEvents" => 1,
        "/domains/0/delivered" => 1,
        "/domains/0/bounced" => 1,
        "/domains/0/hardBounced" => 1,
        "/domains/0/softBounced" => 1,
        "/domains/0/complained" => 1,
        "/domains/0/rejected" => 1,
        "/domains/0/deliveryRate" => 1.1,
        "/domains/0/bounceRate" => 1.1
      }
    )
  end

  def test_deliverability_summary_throws_bad_request_error_with_wiremock
    test_id = "deliverability.summary.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.deliverability.summary(request_options: {
        additional_headers: {
          "X-Test-Id" => "deliverability.summary.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/deliverability",
      query_params: nil,
      expected: 1
    )
  end

  def test_deliverability_summary_throws_unauthorized_error_with_wiremock
    test_id = "deliverability.summary.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.deliverability.summary(request_options: {
        additional_headers: {
          "X-Test-Id" => "deliverability.summary.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/deliverability",
      query_params: nil,
      expected: 1
    )
  end

  def test_deliverability_summary_throws_forbidden_error_with_wiremock
    test_id = "deliverability.summary.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.deliverability.summary(request_options: {
        additional_headers: {
          "X-Test-Id" => "deliverability.summary.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/deliverability",
      query_params: nil,
      expected: 1
    )
  end

  def test_deliverability_summary_throws_too_many_requests_error_with_wiremock
    test_id = "deliverability.summary.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.deliverability.summary(request_options: {
        additional_headers: {
          "X-Test-Id" => "deliverability.summary.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/deliverability",
      query_params: nil,
      expected: 1
    )
  end

  def test_deliverability_summary_throws_internal_server_error_with_wiremock
    test_id = "deliverability.summary.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.deliverability.summary(request_options: {
        additional_headers: {
          "X-Test-Id" => "deliverability.summary.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/deliverability",
      query_params: nil,
      expected: 1
    )
  end
end
