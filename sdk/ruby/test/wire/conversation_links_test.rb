# frozen_string_literal: true

require_relative "wiremock_test_case"

class ConversationLinksWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_conversation_links_list_with_wiremock
    test_id = "conversation_links.list.0"

    result = @client.conversation_links.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "conversation_links.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/links/0/thread/messageCount" => 1,
        "/links/0/a2aContext/activeTaskCount" => 1
      }
    )
  end

  def test_conversation_links_list_throws_bad_request_error_with_wiremock
    test_id = "conversation_links.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.conversation_links.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "conversation_links.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_list_throws_unauthorized_error_with_wiremock
    test_id = "conversation_links.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.conversation_links.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "conversation_links.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_list_throws_forbidden_error_with_wiremock
    test_id = "conversation_links.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.conversation_links.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "conversation_links.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_list_throws_too_many_requests_error_with_wiremock
    test_id = "conversation_links.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.conversation_links.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "conversation_links.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_list_throws_internal_server_error_with_wiremock
    test_id = "conversation_links.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.conversation_links.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "conversation_links.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_create_with_wiremock
    test_id = "conversation_links.create.0"

    result = @client.conversation_links.create(
      email_thread_id: "emailThreadId",
      a2a_context_id: "a2aContextId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "conversation_links.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/link/thread/messageCount" => 1,
        "/link/a2aContext/activeTaskCount" => 1
      }
    )
  end

  def test_conversation_links_create_throws_bad_request_error_with_wiremock
    test_id = "conversation_links.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.conversation_links.create(
        email_thread_id: "emailThreadId",
        a2a_context_id: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_create_throws_unauthorized_error_with_wiremock
    test_id = "conversation_links.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.conversation_links.create(
        email_thread_id: "emailThreadId",
        a2a_context_id: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_create_throws_forbidden_error_with_wiremock
    test_id = "conversation_links.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.conversation_links.create(
        email_thread_id: "emailThreadId",
        a2a_context_id: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_create_throws_too_many_requests_error_with_wiremock
    test_id = "conversation_links.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.conversation_links.create(
        email_thread_id: "emailThreadId",
        a2a_context_id: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_create_throws_internal_server_error_with_wiremock
    test_id = "conversation_links.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.conversation_links.create(
        email_thread_id: "emailThreadId",
        a2a_context_id: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/conversation-links",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_delete_with_wiremock
    test_id = "conversation_links.delete.0"

    @client.conversation_links.delete(
      link_id: "linkId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "conversation_links.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/conversation-links/linkId",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_delete_throws_bad_request_error_with_wiremock
    test_id = "conversation_links.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.conversation_links.delete(
        link_id: "linkId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/conversation-links/linkId",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_delete_throws_unauthorized_error_with_wiremock
    test_id = "conversation_links.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.conversation_links.delete(
        link_id: "linkId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/conversation-links/linkId",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_delete_throws_forbidden_error_with_wiremock
    test_id = "conversation_links.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.conversation_links.delete(
        link_id: "linkId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/conversation-links/linkId",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_delete_throws_too_many_requests_error_with_wiremock
    test_id = "conversation_links.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.conversation_links.delete(
        link_id: "linkId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/conversation-links/linkId",
      query_params: nil,
      expected: 1
    )
  end

  def test_conversation_links_delete_throws_internal_server_error_with_wiremock
    test_id = "conversation_links.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.conversation_links.delete(
        link_id: "linkId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "conversation_links.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/conversation-links/linkId",
      query_params: nil,
      expected: 1
    )
  end
end
