# frozen_string_literal: true

require_relative "wiremock_test_case"

class DomainsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_domains_list_with_wiremock
    test_id = "domains.list.0"

    @client.domains.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "domains.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_list_throws_bad_request_error_with_wiremock
    test_id = "domains.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_list_throws_unauthorized_error_with_wiremock
    test_id = "domains.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.domains.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_list_throws_forbidden_error_with_wiremock
    test_id = "domains.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.domains.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_list_throws_too_many_requests_error_with_wiremock
    test_id = "domains.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_list_throws_internal_server_error_with_wiremock
    test_id = "domains.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.domains.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_create_with_wiremock
    test_id = "domains.create.0"

    @client.domains.create(
      domain: "domain",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.create.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_create_throws_bad_request_error_with_wiremock
    test_id = "domains.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.create(
        domain: "domain",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.create.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_create_throws_unauthorized_error_with_wiremock
    test_id = "domains.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.domains.create(
        domain: "domain",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.create.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_create_throws_forbidden_error_with_wiremock
    test_id = "domains.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.domains.create(
        domain: "domain",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.create.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_create_throws_too_many_requests_error_with_wiremock
    test_id = "domains.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.create(
        domain: "domain",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.create.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_create_throws_internal_server_error_with_wiremock
    test_id = "domains.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.domains.create(
        domain: "domain",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.create.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_get_with_wiremock
    test_id = "domains.get.0"

    @client.domains.get(
      domain_id: "domainId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_get_throws_bad_request_error_with_wiremock
    test_id = "domains.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.get(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_get_throws_unauthorized_error_with_wiremock
    test_id = "domains.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.domains.get(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_get_throws_forbidden_error_with_wiremock
    test_id = "domains.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.domains.get(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_get_throws_too_many_requests_error_with_wiremock
    test_id = "domains.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.get(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_get_throws_internal_server_error_with_wiremock
    test_id = "domains.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.domains.get(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_delete_with_wiremock
    test_id = "domains.delete.0"

    @client.domains.delete(
      domain_id: "domainId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.delete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_delete_throws_bad_request_error_with_wiremock
    test_id = "domains.delete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.delete(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.delete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_delete_throws_unauthorized_error_with_wiremock
    test_id = "domains.delete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.domains.delete(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.delete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_delete_throws_forbidden_error_with_wiremock
    test_id = "domains.delete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.domains.delete(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.delete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_delete_throws_too_many_requests_error_with_wiremock
    test_id = "domains.delete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.delete(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.delete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_delete_throws_internal_server_error_with_wiremock
    test_id = "domains.delete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.domains.delete(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.delete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "DELETE",
      url_path: "/v1/domains/domainId",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_verify_with_wiremock
    test_id = "domains.verify.0"

    @client.domains.verify(
      domain_id: "domainId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "domains.verify.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains/domainId/verify",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_verify_throws_bad_request_error_with_wiremock
    test_id = "domains.verify.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.verify(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.verify.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains/domainId/verify",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_verify_throws_unauthorized_error_with_wiremock
    test_id = "domains.verify.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.domains.verify(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.verify.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains/domainId/verify",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_verify_throws_forbidden_error_with_wiremock
    test_id = "domains.verify.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.domains.verify(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.verify.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains/domainId/verify",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_verify_throws_too_many_requests_error_with_wiremock
    test_id = "domains.verify.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.domains.verify(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.verify.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains/domainId/verify",
      query_params: nil,
      expected: 1
    )
  end

  def test_domains_verify_throws_internal_server_error_with_wiremock
    test_id = "domains.verify.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.domains.verify(
        domain_id: "domainId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "domains.verify.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/domains/domainId/verify",
      query_params: nil,
      expected: 1
    )
  end
end
