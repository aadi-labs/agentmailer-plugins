# frozen_string_literal: true

require_relative "wiremock_test_case"

class PodsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_pods_list_with_wiremock
    test_id = "pods.list.0"

    @client.pods.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "pods.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_list_throws_bad_request_error_with_wiremock
    test_id = "pods.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_list_throws_unauthorized_error_with_wiremock
    test_id = "pods.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.pods.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_list_throws_forbidden_error_with_wiremock
    test_id = "pods.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.pods.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_list_throws_too_many_requests_error_with_wiremock
    test_id = "pods.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_list_throws_internal_server_error_with_wiremock
    test_id = "pods.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.pods.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_create_with_wiremock
    test_id = "pods.create.0"

    @client.pods.create(
      name: "name",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_create_throws_bad_request_error_with_wiremock
    test_id = "pods.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.create(
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_create_throws_unauthorized_error_with_wiremock
    test_id = "pods.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.pods.create(
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_create_throws_forbidden_error_with_wiremock
    test_id = "pods.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.pods.create(
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_create_throws_too_many_requests_error_with_wiremock
    test_id = "pods.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.create(
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_create_throws_internal_server_error_with_wiremock
    test_id = "pods.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.pods.create(
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/pods",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_get_with_wiremock
    test_id = "pods.get.0"

    @client.pods.get(
      pod_id: "podId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_get_throws_bad_request_error_with_wiremock
    test_id = "pods.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.get(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_get_throws_unauthorized_error_with_wiremock
    test_id = "pods.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.pods.get(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_get_throws_forbidden_error_with_wiremock
    test_id = "pods.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.pods.get(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_get_throws_too_many_requests_error_with_wiremock
    test_id = "pods.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.get(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_get_throws_internal_server_error_with_wiremock
    test_id = "pods.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.pods.get(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_delete_with_wiremock
    test_id = "pods.delete.0"

    @client.pods.delete(
      pod_id: "podId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_delete_throws_bad_request_error_with_wiremock
    test_id = "pods.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.delete(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_delete_throws_unauthorized_error_with_wiremock
    test_id = "pods.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.pods.delete(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_delete_throws_forbidden_error_with_wiremock
    test_id = "pods.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.pods.delete(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_delete_throws_too_many_requests_error_with_wiremock
    test_id = "pods.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.delete(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_delete_throws_internal_server_error_with_wiremock
    test_id = "pods.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.pods.delete(
        pod_id: "podId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_update_with_wiremock
    test_id = "pods.update.0"

    @client.pods.update(
      pod_id: "podId",
      name: "name",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "pods.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_update_throws_bad_request_error_with_wiremock
    test_id = "pods.update.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.update(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.update.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_update_throws_unauthorized_error_with_wiremock
    test_id = "pods.update.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.pods.update(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.update.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_update_throws_forbidden_error_with_wiremock
    test_id = "pods.update.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.pods.update(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.update.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_update_throws_too_many_requests_error_with_wiremock
    test_id = "pods.update.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.pods.update(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.update.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end

  def test_pods_update_throws_internal_server_error_with_wiremock
    test_id = "pods.update.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.pods.update(
        pod_id: "podId",
        name: "x",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "pods.update.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/pods/podId",
      query_params: nil,
      expected: 1
    )
  end
end
