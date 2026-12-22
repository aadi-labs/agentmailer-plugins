# frozen_string_literal: true

require_relative "wiremock_test_case"

class ContactsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_contacts_list_with_wiremock
    test_id = "contacts.list.0"

    @client.contacts.list(request_options: {
      additional_headers: {
        "X-Test-Id" => "contacts.list.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_list_throws_bad_request_error_with_wiremock
    test_id = "contacts.list.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.list.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_list_throws_unauthorized_error_with_wiremock
    test_id = "contacts.list.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.contacts.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.list.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_list_throws_forbidden_error_with_wiremock
    test_id = "contacts.list.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.contacts.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.list.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_list_throws_too_many_requests_error_with_wiremock
    test_id = "contacts.list.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.list.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_list_throws_internal_server_error_with_wiremock
    test_id = "contacts.list.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.contacts.list(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.list.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_create_with_wiremock
    test_id = "contacts.create.0"

    @client.contacts.create(request_options: {
      additional_headers: {
        "X-Test-Id" => "contacts.create.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_create_throws_bad_request_error_with_wiremock
    test_id = "contacts.create.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.create.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_create_throws_unauthorized_error_with_wiremock
    test_id = "contacts.create.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.contacts.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.create.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_create_throws_forbidden_error_with_wiremock
    test_id = "contacts.create.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.contacts.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.create.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_create_throws_too_many_requests_error_with_wiremock
    test_id = "contacts.create.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.create.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_create_throws_internal_server_error_with_wiremock
    test_id = "contacts.create.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.contacts.create(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.create.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/contacts",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_lookup_with_wiremock
    test_id = "contacts.lookup.0"

    @client.contacts.lookup(request_options: {
      additional_headers: {
        "X-Test-Id" => "contacts.lookup.0"
      }
    })

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/lookup",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_lookup_throws_bad_request_error_with_wiremock
    test_id = "contacts.lookup.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.lookup(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.lookup.1"
        }
      })
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/lookup",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_lookup_throws_unauthorized_error_with_wiremock
    test_id = "contacts.lookup.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.contacts.lookup(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.lookup.2"
        }
      })
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/lookup",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_lookup_throws_forbidden_error_with_wiremock
    test_id = "contacts.lookup.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.contacts.lookup(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.lookup.3"
        }
      })
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/lookup",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_lookup_throws_too_many_requests_error_with_wiremock
    test_id = "contacts.lookup.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.lookup(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.lookup.4"
        }
      })
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/lookup",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_lookup_throws_internal_server_error_with_wiremock
    test_id = "contacts.lookup.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.contacts.lookup(request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.lookup.5"
        }
      })
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/lookup",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_get_with_wiremock
    test_id = "contacts.get.0"

    @client.contacts.get(
      contact_id: "contactId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.get.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_get_throws_bad_request_error_with_wiremock
    test_id = "contacts.get.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.get(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.get.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_get_throws_unauthorized_error_with_wiremock
    test_id = "contacts.get.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.contacts.get(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.get.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_get_throws_forbidden_error_with_wiremock
    test_id = "contacts.get.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.contacts.get(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.get.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_get_throws_too_many_requests_error_with_wiremock
    test_id = "contacts.get.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.get(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.get.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_get_throws_internal_server_error_with_wiremock
    test_id = "contacts.get.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.contacts.get(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.get.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_update_with_wiremock
    test_id = "contacts.update.0"

    @client.contacts.update(
      contact_id: "contactId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "contacts.update.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_update_throws_bad_request_error_with_wiremock
    test_id = "contacts.update.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.update(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.update.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_update_throws_unauthorized_error_with_wiremock
    test_id = "contacts.update.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.contacts.update(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.update.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_update_throws_forbidden_error_with_wiremock
    test_id = "contacts.update.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.contacts.update(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.update.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_update_throws_too_many_requests_error_with_wiremock
    test_id = "contacts.update.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.contacts.update(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.update.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end

  def test_contacts_update_throws_internal_server_error_with_wiremock
    test_id = "contacts.update.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.contacts.update(
        contact_id: "contactId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "contacts.update.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "PATCH",
      url_path: "/v1/contacts/contactId",
      query_params: nil,
      expected: 1
    )
  end
end
