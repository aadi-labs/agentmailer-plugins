# frozen_string_literal: true

require_relative "wiremock_test_case"

class InboxesWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_inboxes_list_with_wiremock
    test_id = "inboxes.list.0"

    @client.inboxes.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "inboxes.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_list_throws_bad_request_error_with_wiremock
    test_id = "inboxes.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_list_throws_unauthorized_error_with_wiremock
    test_id = "inboxes.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.inboxes.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_list_throws_forbidden_error_with_wiremock
    test_id = "inboxes.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.inboxes.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_list_throws_too_many_requests_error_with_wiremock
    test_id = "inboxes.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_list_throws_internal_server_error_with_wiremock
    test_id = "inboxes.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.inboxes.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_create_with_wiremock
    test_id = "inboxes.create.0"

    @client.inboxes.create(request_options: {
      additional_headers: {
        "X-Test-Id" => "inboxes.create.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_create_throws_bad_request_error_with_wiremock
    test_id = "inboxes.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.create.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_create_throws_unauthorized_error_with_wiremock
    test_id = "inboxes.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.inboxes.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.create.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_create_throws_forbidden_error_with_wiremock
    test_id = "inboxes.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.inboxes.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.create.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_create_throws_too_many_requests_error_with_wiremock
    test_id = "inboxes.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.create.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_create_throws_internal_server_error_with_wiremock
    test_id = "inboxes.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.inboxes.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.create.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_get_with_wiremock
    test_id = "inboxes.get.0"

    @client.inboxes.get(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_get_throws_bad_request_error_with_wiremock
    test_id = "inboxes.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.get(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_get_throws_unauthorized_error_with_wiremock
    test_id = "inboxes.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.inboxes.get(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_get_throws_forbidden_error_with_wiremock
    test_id = "inboxes.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.inboxes.get(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_get_throws_too_many_requests_error_with_wiremock
    test_id = "inboxes.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.get(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_get_throws_internal_server_error_with_wiremock
    test_id = "inboxes.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.inboxes.get(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_delete_with_wiremock
    test_id = "inboxes.delete.0"

    @client.inboxes.delete(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_delete_throws_bad_request_error_with_wiremock
    test_id = "inboxes.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.delete(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_delete_throws_unauthorized_error_with_wiremock
    test_id = "inboxes.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.inboxes.delete(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_delete_throws_forbidden_error_with_wiremock
    test_id = "inboxes.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.inboxes.delete(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_delete_throws_too_many_requests_error_with_wiremock
    test_id = "inboxes.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.delete(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_delete_throws_internal_server_error_with_wiremock
    test_id = "inboxes.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.inboxes.delete(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_update_with_wiremock
    test_id = "inboxes.update.0"

    @client.inboxes.update(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_update_throws_bad_request_error_with_wiremock
    test_id = "inboxes.update.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.update(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.update.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_update_throws_unauthorized_error_with_wiremock
    test_id = "inboxes.update.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.inboxes.update(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.update.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_update_throws_forbidden_error_with_wiremock
    test_id = "inboxes.update.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.inboxes.update(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.update.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_update_throws_too_many_requests_error_with_wiremock
    test_id = "inboxes.update.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.update(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.update.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_update_throws_internal_server_error_with_wiremock
    test_id = "inboxes.update.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.inboxes.update(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.update.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_issue_credentials_with_wiremock
    test_id = "inboxes.issue_credentials.0"

    result = @client.inboxes.issue_credentials(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "inboxes.issue_credentials.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/credentials",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/imap/port" => 1,
        "/smtp/port" => 1
      }
    )
  end

  def test_inboxes_issue_credentials_throws_bad_request_error_with_wiremock
    test_id = "inboxes.issue_credentials.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.issue_credentials(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.issue_credentials.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/credentials",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_issue_credentials_throws_unauthorized_error_with_wiremock
    test_id = "inboxes.issue_credentials.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.inboxes.issue_credentials(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.issue_credentials.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/credentials",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_issue_credentials_throws_forbidden_error_with_wiremock
    test_id = "inboxes.issue_credentials.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.inboxes.issue_credentials(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.issue_credentials.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/credentials",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_issue_credentials_throws_too_many_requests_error_with_wiremock
    test_id = "inboxes.issue_credentials.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.inboxes.issue_credentials(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.issue_credentials.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/credentials",
      query_params: nil,
      expected: 1
    )
  end

  def test_inboxes_issue_credentials_throws_internal_server_error_with_wiremock
    test_id = "inboxes.issue_credentials.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.inboxes.issue_credentials(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "inboxes.issue_credentials.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/credentials",
      query_params: nil,
      expected: 1
    )
  end
end
