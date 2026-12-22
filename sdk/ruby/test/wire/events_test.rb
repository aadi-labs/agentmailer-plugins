# frozen_string_literal: true

require_relative "wiremock_test_case"

class EventsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_events_create_ticket_with_wiremock
    test_id = "events.create_ticket.0"

    result = @client.events.create_ticket(
      pod_id: "podId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "events.create_ticket.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/events/tickets",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/expiresIn" => 1
      }
    )
  end

  def test_events_create_ticket_throws_bad_request_error_with_wiremock
    test_id = "events.create_ticket.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.events.create_ticket(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "events.create_ticket.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/events/tickets",
      query_params: nil,
      expected: 1
    )
  end

  def test_events_create_ticket_throws_unauthorized_error_with_wiremock
    test_id = "events.create_ticket.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.events.create_ticket(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "events.create_ticket.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/events/tickets",
      query_params: nil,
      expected: 1
    )
  end

  def test_events_create_ticket_throws_forbidden_error_with_wiremock
    test_id = "events.create_ticket.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.events.create_ticket(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "events.create_ticket.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/events/tickets",
      query_params: nil,
      expected: 1
    )
  end

  def test_events_create_ticket_throws_too_many_requests_error_with_wiremock
    test_id = "events.create_ticket.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.events.create_ticket(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "events.create_ticket.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/events/tickets",
      query_params: nil,
      expected: 1
    )
  end

  def test_events_create_ticket_throws_internal_server_error_with_wiremock
    test_id = "events.create_ticket.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.events.create_ticket(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "events.create_ticket.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/events/tickets",
      query_params: nil,
      expected: 1
    )
  end
end
