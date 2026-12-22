# frozen_string_literal: true

require_relative "wiremock_test_case"

class ListsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_lists_list_with_wiremock
    test_id = "lists.list.0"

    @client.lists.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "lists.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_list_throws_bad_request_error_with_wiremock
    test_id = "lists.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_list_throws_unauthorized_error_with_wiremock
    test_id = "lists.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.lists.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_list_throws_forbidden_error_with_wiremock
    test_id = "lists.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.lists.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_list_throws_too_many_requests_error_with_wiremock
    test_id = "lists.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_list_throws_internal_server_error_with_wiremock
    test_id = "lists.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.lists.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_create_with_wiremock
    test_id = "lists.create.0"

    @client.lists.create(
      pod_id: "podId",
      name: "name",
      kind: "allow",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_create_throws_bad_request_error_with_wiremock
    test_id = "lists.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.create(
        pod_id: "podId",
        name: "x",
        kind: "allow",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_create_throws_unauthorized_error_with_wiremock
    test_id = "lists.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.lists.create(
        pod_id: "podId",
        name: "x",
        kind: "allow",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_create_throws_forbidden_error_with_wiremock
    test_id = "lists.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.lists.create(
        pod_id: "podId",
        name: "x",
        kind: "allow",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_create_throws_too_many_requests_error_with_wiremock
    test_id = "lists.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.create(
        pod_id: "podId",
        name: "x",
        kind: "allow",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_create_throws_internal_server_error_with_wiremock
    test_id = "lists.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.lists.create(
        pod_id: "podId",
        name: "x",
        kind: "allow",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_delete_with_wiremock
    test_id = "lists.delete.0"

    @client.lists.delete(
      list_id: "listId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_delete_throws_bad_request_error_with_wiremock
    test_id = "lists.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.delete(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_delete_throws_unauthorized_error_with_wiremock
    test_id = "lists.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.lists.delete(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_delete_throws_forbidden_error_with_wiremock
    test_id = "lists.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.lists.delete(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_delete_throws_too_many_requests_error_with_wiremock
    test_id = "lists.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.delete(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_delete_throws_internal_server_error_with_wiremock
    test_id = "lists.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.lists.delete(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_add_entry_with_wiremock
    test_id = "lists.add_entry.0"

    @client.lists.add_entry(
      list_id: "listId",
      address_pattern: "addressPattern",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.add_entry.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_add_entry_throws_bad_request_error_with_wiremock
    test_id = "lists.add_entry.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.add_entry(
        list_id: "listId",
        address_pattern: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.add_entry.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_add_entry_throws_unauthorized_error_with_wiremock
    test_id = "lists.add_entry.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.lists.add_entry(
        list_id: "listId",
        address_pattern: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.add_entry.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_add_entry_throws_forbidden_error_with_wiremock
    test_id = "lists.add_entry.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.lists.add_entry(
        list_id: "listId",
        address_pattern: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.add_entry.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_add_entry_throws_too_many_requests_error_with_wiremock
    test_id = "lists.add_entry.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.add_entry(
        list_id: "listId",
        address_pattern: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.add_entry.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_add_entry_throws_internal_server_error_with_wiremock
    test_id = "lists.add_entry.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.lists.add_entry(
        list_id: "listId",
        address_pattern: "foo",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.add_entry.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_remove_entry_with_wiremock
    test_id = "lists.remove_entry.0"

    @client.lists.remove_entry(
      list_id: "listId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "lists.remove_entry.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_remove_entry_throws_bad_request_error_with_wiremock
    test_id = "lists.remove_entry.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.remove_entry(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.remove_entry.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_remove_entry_throws_unauthorized_error_with_wiremock
    test_id = "lists.remove_entry.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.lists.remove_entry(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.remove_entry.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_remove_entry_throws_forbidden_error_with_wiremock
    test_id = "lists.remove_entry.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.lists.remove_entry(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.remove_entry.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_remove_entry_throws_too_many_requests_error_with_wiremock
    test_id = "lists.remove_entry.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.lists.remove_entry(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.remove_entry.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end

  def test_lists_remove_entry_throws_internal_server_error_with_wiremock
    test_id = "lists.remove_entry.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.lists.remove_entry(
        list_id: "listId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "lists.remove_entry.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/lists/listId/entries",
      query_params: nil,
      expected: 1
    )
  end
end
