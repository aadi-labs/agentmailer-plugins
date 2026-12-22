# frozen_string_literal: true

require_relative "wiremock_test_case"

class DraftsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_drafts_list_with_wiremock
    test_id = "drafts.list.0"

    result = @client.drafts.list(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "drafts.list.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/drafts/0/version" => 1
      }
    )
  end

  def test_drafts_list_throws_bad_request_error_with_wiremock
    test_id = "drafts.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.list.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_list_throws_unauthorized_error_with_wiremock
    test_id = "drafts.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.drafts.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.list.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_list_throws_forbidden_error_with_wiremock
    test_id = "drafts.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.drafts.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.list.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_list_throws_too_many_requests_error_with_wiremock
    test_id = "drafts.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.list.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_list_throws_internal_server_error_with_wiremock
    test_id = "drafts.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.drafts.list(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.list.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_create_with_wiremock
    test_id = "drafts.create.0"

    result = @client.drafts.create(
      inbox_id: "inboxId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "drafts.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/draft/version" => 1
      }
    )
  end

  def test_drafts_create_throws_bad_request_error_with_wiremock
    test_id = "drafts.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.create(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_create_throws_unauthorized_error_with_wiremock
    test_id = "drafts.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.drafts.create(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_create_throws_forbidden_error_with_wiremock
    test_id = "drafts.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.drafts.create(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_create_throws_too_many_requests_error_with_wiremock
    test_id = "drafts.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.create(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_create_throws_internal_server_error_with_wiremock
    test_id = "drafts.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.drafts.create(
        inbox_id: "inboxId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_get_with_wiremock
    test_id = "drafts.get.0"

    result = @client.drafts.get(
      inbox_id: "inboxId",
      draft_id: "draftId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "drafts.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/draft/version" => 1
      }
    )
  end

  def test_drafts_get_throws_bad_request_error_with_wiremock
    test_id = "drafts.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.get(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_get_throws_unauthorized_error_with_wiremock
    test_id = "drafts.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.drafts.get(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_get_throws_forbidden_error_with_wiremock
    test_id = "drafts.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.drafts.get(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_get_throws_too_many_requests_error_with_wiremock
    test_id = "drafts.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.get(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_get_throws_internal_server_error_with_wiremock
    test_id = "drafts.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.drafts.get(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_delete_with_wiremock
    test_id = "drafts.delete.0"

    @client.drafts.delete(
      inbox_id: "inboxId",
      draft_id: "draftId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "drafts.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_delete_throws_bad_request_error_with_wiremock
    test_id = "drafts.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.delete(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_delete_throws_unauthorized_error_with_wiremock
    test_id = "drafts.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.drafts.delete(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_delete_throws_forbidden_error_with_wiremock
    test_id = "drafts.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.drafts.delete(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_delete_throws_too_many_requests_error_with_wiremock
    test_id = "drafts.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.delete(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_delete_throws_internal_server_error_with_wiremock
    test_id = "drafts.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.drafts.delete(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_update_with_wiremock
    test_id = "drafts.update.0"

    result = @client.drafts.update(
      inbox_id: "inboxId",
      draft_id: "draftId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "drafts.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/draft/version" => 1
      }
    )
  end

  def test_drafts_update_throws_bad_request_error_with_wiremock
    test_id = "drafts.update.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.update(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.update.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_update_throws_unauthorized_error_with_wiremock
    test_id = "drafts.update.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.drafts.update(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.update.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_update_throws_forbidden_error_with_wiremock
    test_id = "drafts.update.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.drafts.update(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.update.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_update_throws_too_many_requests_error_with_wiremock
    test_id = "drafts.update.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.update(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.update.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_update_throws_internal_server_error_with_wiremock
    test_id = "drafts.update.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.drafts.update(
        inbox_id: "inboxId",
        draft_id: "draftId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.update.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/inboxes/inboxId/drafts/draftId",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_send__with_wiremock
    test_id = "drafts.send_.0"

    result = @client.drafts.send_(
      inbox_id: "inboxId",
      draft_id: "draftId",
      idempotency_key: "Idempotency-Key",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "drafts.send_.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts/draftId/send",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/message/attachments/0/size" => 1
      }
    )
  end

  def test_drafts_send__throws_bad_request_error_with_wiremock
    test_id = "drafts.send_.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.send_(
        inbox_id: "inboxId",
        draft_id: "draftId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.send_.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts/draftId/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_send__throws_unauthorized_error_with_wiremock
    test_id = "drafts.send_.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.drafts.send_(
        inbox_id: "inboxId",
        draft_id: "draftId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.send_.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts/draftId/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_send__throws_forbidden_error_with_wiremock
    test_id = "drafts.send_.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.drafts.send_(
        inbox_id: "inboxId",
        draft_id: "draftId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.send_.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts/draftId/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_send__throws_too_many_requests_error_with_wiremock
    test_id = "drafts.send_.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.drafts.send_(
        inbox_id: "inboxId",
        draft_id: "draftId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.send_.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts/draftId/send",
      query_params: nil,
      expected: 1
    )
  end

  def test_drafts_send__throws_internal_server_error_with_wiremock
    test_id = "drafts.send_.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.drafts.send_(
        inbox_id: "inboxId",
        draft_id: "draftId",
        idempotency_key: "idempotencyKey",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "drafts.send_.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/drafts/draftId/send",
      query_params: nil,
      expected: 1
    )
  end
end
