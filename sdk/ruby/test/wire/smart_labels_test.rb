# frozen_string_literal: true

require_relative "wiremock_test_case"

class SmartLabelsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_smart_labels_list_with_wiremock
    test_id = "smart_labels.list.0"

    result = @client.smart_labels.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "smart_labels.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/smartLabels/0/minConfidence" => 1.1
      }
    )
  end

  def test_smart_labels_list_throws_bad_request_error_with_wiremock
    test_id = "smart_labels.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_list_throws_unauthorized_error_with_wiremock
    test_id = "smart_labels.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.smart_labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_list_throws_forbidden_error_with_wiremock
    test_id = "smart_labels.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.smart_labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_list_throws_too_many_requests_error_with_wiremock
    test_id = "smart_labels.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_list_throws_internal_server_error_with_wiremock
    test_id = "smart_labels.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.smart_labels.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_create_with_wiremock
    test_id = "smart_labels.create.0"

    result = @client.smart_labels.create(
      name: "name",
      label_name: "labelName",
      prompt: "prompt",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/smartLabel/minConfidence" => 1.1
      }
    )
  end

  def test_smart_labels_create_throws_bad_request_error_with_wiremock
    test_id = "smart_labels.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.create(
        name: "x",
        label_name: "x",
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_create_throws_unauthorized_error_with_wiremock
    test_id = "smart_labels.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.smart_labels.create(
        name: "x",
        label_name: "x",
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_create_throws_forbidden_error_with_wiremock
    test_id = "smart_labels.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.smart_labels.create(
        name: "x",
        label_name: "x",
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_create_throws_too_many_requests_error_with_wiremock
    test_id = "smart_labels.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.create(
        name: "x",
        label_name: "x",
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_create_throws_internal_server_error_with_wiremock
    test_id = "smart_labels.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.smart_labels.create(
        name: "x",
        label_name: "x",
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_preview_with_wiremock
    test_id = "smart_labels.preview.0"

    result = @client.smart_labels.preview(
      prompt: "prompt",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.preview.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels/preview",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/minConfidence" => 1.1,
        "/evaluatedCount" => 1,
        "/matchedCount" => 1,
        "/samples/0/probability" => 1.1,
        "/samples/0/confidencePercent" => 1
      }
    )
  end

  def test_smart_labels_preview_throws_bad_request_error_with_wiremock
    test_id = "smart_labels.preview.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.preview(
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.preview.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels/preview",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_preview_throws_unauthorized_error_with_wiremock
    test_id = "smart_labels.preview.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.smart_labels.preview(
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.preview.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels/preview",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_preview_throws_forbidden_error_with_wiremock
    test_id = "smart_labels.preview.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.smart_labels.preview(
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.preview.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels/preview",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_preview_throws_too_many_requests_error_with_wiremock
    test_id = "smart_labels.preview.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.preview(
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.preview.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels/preview",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_preview_throws_internal_server_error_with_wiremock
    test_id = "smart_labels.preview.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.smart_labels.preview(
        prompt: "alpha",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.preview.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/smart-labels/preview",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_get_with_wiremock
    test_id = "smart_labels.get.0"

    result = @client.smart_labels.get(
      smart_label_id: "smartLabelId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/smartLabel/minConfidence" => 1.1
      }
    )
  end

  def test_smart_labels_get_throws_bad_request_error_with_wiremock
    test_id = "smart_labels.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.get(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_get_throws_unauthorized_error_with_wiremock
    test_id = "smart_labels.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.smart_labels.get(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_get_throws_forbidden_error_with_wiremock
    test_id = "smart_labels.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.smart_labels.get(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_get_throws_too_many_requests_error_with_wiremock
    test_id = "smart_labels.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.get(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_get_throws_internal_server_error_with_wiremock
    test_id = "smart_labels.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.smart_labels.get(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_delete_with_wiremock
    test_id = "smart_labels.delete.0"

    @client.smart_labels.delete(
      smart_label_id: "smartLabelId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_delete_throws_bad_request_error_with_wiremock
    test_id = "smart_labels.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.delete(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_delete_throws_unauthorized_error_with_wiremock
    test_id = "smart_labels.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.smart_labels.delete(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_delete_throws_forbidden_error_with_wiremock
    test_id = "smart_labels.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.smart_labels.delete(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_delete_throws_too_many_requests_error_with_wiremock
    test_id = "smart_labels.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.delete(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_delete_throws_internal_server_error_with_wiremock
    test_id = "smart_labels.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.smart_labels.delete(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_update_with_wiremock
    test_id = "smart_labels.update.0"

    result = @client.smart_labels.update(
      smart_label_id: "smartLabelId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "smart_labels.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/smartLabel/minConfidence" => 1.1
      }
    )
  end

  def test_smart_labels_update_throws_bad_request_error_with_wiremock
    test_id = "smart_labels.update.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.update(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.update.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_update_throws_unauthorized_error_with_wiremock
    test_id = "smart_labels.update.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.smart_labels.update(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.update.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_update_throws_forbidden_error_with_wiremock
    test_id = "smart_labels.update.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.smart_labels.update(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.update.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_update_throws_too_many_requests_error_with_wiremock
    test_id = "smart_labels.update.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.smart_labels.update(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.update.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end

  def test_smart_labels_update_throws_internal_server_error_with_wiremock
    test_id = "smart_labels.update.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.smart_labels.update(
        smart_label_id: "smartLabelId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "smart_labels.update.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/smart-labels/smartLabelId",
      query_params: nil,
      expected: 1
    )
  end
end
