# frozen_string_literal: true

require_relative "wiremock_test_case"

class PeersWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_peers_resolve_with_wiremock
    test_id = "peers.resolve.0"

    @client.peers.resolve(request_options: {
      additional_headers: {
        "X-Test-Id" => "peers.resolve.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/peers/resolve",
      query_params: nil,
      expected: 1
    )
  end

  def test_peers_resolve_throws_bad_request_error_with_wiremock
    test_id = "peers.resolve.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.peers.resolve(request_options: {
        additional_headers: {
          "X-Test-Id" => "peers.resolve.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/peers/resolve",
      query_params: nil,
      expected: 1
    )
  end

  def test_peers_resolve_throws_unauthorized_error_with_wiremock
    test_id = "peers.resolve.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.peers.resolve(request_options: {
        additional_headers: {
          "X-Test-Id" => "peers.resolve.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/peers/resolve",
      query_params: nil,
      expected: 1
    )
  end

  def test_peers_resolve_throws_forbidden_error_with_wiremock
    test_id = "peers.resolve.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.peers.resolve(request_options: {
        additional_headers: {
          "X-Test-Id" => "peers.resolve.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/peers/resolve",
      query_params: nil,
      expected: 1
    )
  end

  def test_peers_resolve_throws_too_many_requests_error_with_wiremock
    test_id = "peers.resolve.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.peers.resolve(request_options: {
        additional_headers: {
          "X-Test-Id" => "peers.resolve.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/peers/resolve",
      query_params: nil,
      expected: 1
    )
  end

  def test_peers_resolve_throws_internal_server_error_with_wiremock
    test_id = "peers.resolve.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.peers.resolve(request_options: {
        additional_headers: {
          "X-Test-Id" => "peers.resolve.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/peers/resolve",
      query_params: nil,
      expected: 1
    )
  end
end
