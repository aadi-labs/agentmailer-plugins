# frozen_string_literal: true

require_relative "wiremock_test_case"

class AttachmentsWireTest < WireMockTestCase
  def setup
    super

    @client = AgentMailer::Client.new(
      token: "<token>",
      base_url: WIREMOCK_BASE_URL,
      max_retries: 0
    )
  end

  def test_attachments_upload_with_wiremock
    test_id = "attachments.upload.0"

    @client.attachments.upload(
      inbox_id: "inboxId",
      filename: "filename",
      content_type: "contentType",
      size: 1,
      checksum_sha256: "checksumSha256",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "attachments.upload.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      query_params: nil,
      expected: 1
    )

    verify_request_body_numbers(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      expected: {
        "/size" => 1
      }
    )
  end

  def test_attachments_upload_throws_bad_request_error_with_wiremock
    test_id = "attachments.upload.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.attachments.upload(
        inbox_id: "inboxId",
        filename: "x",
        content_type: "x",
        size: 31457280,
        checksum_sha256: "checksumSha256",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.upload.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      query_params: nil,
      expected: 1
    )

    verify_request_body_numbers(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      expected: {
        "/size" => 31457280
      }
    )
  end

  def test_attachments_upload_throws_unauthorized_error_with_wiremock
    test_id = "attachments.upload.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.attachments.upload(
        inbox_id: "inboxId",
        filename: "x",
        content_type: "x",
        size: 31457280,
        checksum_sha256: "checksumSha256",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.upload.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      query_params: nil,
      expected: 1
    )

    verify_request_body_numbers(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      expected: {
        "/size" => 31457280
      }
    )
  end

  def test_attachments_upload_throws_forbidden_error_with_wiremock
    test_id = "attachments.upload.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.attachments.upload(
        inbox_id: "inboxId",
        filename: "x",
        content_type: "x",
        size: 31457280,
        checksum_sha256: "checksumSha256",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.upload.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      query_params: nil,
      expected: 1
    )

    verify_request_body_numbers(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      expected: {
        "/size" => 31457280
      }
    )
  end

  def test_attachments_upload_throws_too_many_requests_error_with_wiremock
    test_id = "attachments.upload.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.attachments.upload(
        inbox_id: "inboxId",
        filename: "x",
        content_type: "x",
        size: 31457280,
        checksum_sha256: "checksumSha256",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.upload.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      query_params: nil,
      expected: 1
    )

    verify_request_body_numbers(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      expected: {
        "/size" => 31457280
      }
    )
  end

  def test_attachments_upload_throws_internal_server_error_with_wiremock
    test_id = "attachments.upload.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.attachments.upload(
        inbox_id: "inboxId",
        filename: "x",
        content_type: "x",
        size: 31457280,
        checksum_sha256: "checksumSha256",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.upload.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      query_params: nil,
      expected: 1
    )

    verify_request_body_numbers(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments",
      expected: {
        "/size" => 31457280
      }
    )
  end

  def test_attachments_complete_with_wiremock
    test_id = "attachments.complete.0"

    result = @client.attachments.complete(
      inbox_id: "inboxId",
      attachment_id: "attachmentId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "attachments.complete.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/complete",
      query_params: nil,
      expected: 1
    )

    verify_response_numbers(
      actual: result,
      expected: {
        "/attachment/size" => 1
      }
    )
  end

  def test_attachments_complete_throws_bad_request_error_with_wiremock
    test_id = "attachments.complete.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.attachments.complete(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.complete.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/complete",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_complete_throws_unauthorized_error_with_wiremock
    test_id = "attachments.complete.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.attachments.complete(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.complete.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/complete",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_complete_throws_forbidden_error_with_wiremock
    test_id = "attachments.complete.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.attachments.complete(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.complete.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/complete",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_complete_throws_too_many_requests_error_with_wiremock
    test_id = "attachments.complete.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.attachments.complete(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.complete.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/complete",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_complete_throws_internal_server_error_with_wiremock
    test_id = "attachments.complete.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.attachments.complete(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.complete.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "POST",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/complete",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_download_with_wiremock
    test_id = "attachments.download.0"

    @client.attachments.download(
      inbox_id: "inboxId",
      attachment_id: "attachmentId",
      request_options: {
        additional_headers: {
          "X-Test-Id" => "attachments.download.0"
        }
      }
    )

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/download",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_download_throws_bad_request_error_with_wiremock
    test_id = "attachments.download.1"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.attachments.download(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.download.1"
          }
        }
      )
    end

    assert_equal 400, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/download",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_download_throws_unauthorized_error_with_wiremock
    test_id = "attachments.download.2"

    error = assert_raises(AgentMailer::Errors::UnauthorizedError) do
      @client.attachments.download(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.download.2"
          }
        }
      )
    end

    assert_equal 401, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/download",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_download_throws_forbidden_error_with_wiremock
    test_id = "attachments.download.3"

    error = assert_raises(AgentMailer::Errors::ForbiddenError) do
      @client.attachments.download(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.download.3"
          }
        }
      )
    end

    assert_equal 403, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/download",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_download_throws_too_many_requests_error_with_wiremock
    test_id = "attachments.download.4"

    error = assert_raises(AgentMailer::Errors::ClientError) do
      @client.attachments.download(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.download.4"
          }
        }
      )
    end

    assert_equal 429, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/download",
      query_params: nil,
      expected: 1
    )
  end

  def test_attachments_download_throws_internal_server_error_with_wiremock
    test_id = "attachments.download.5"

    error = assert_raises(AgentMailer::Errors::ServerError) do
      @client.attachments.download(
        inbox_id: "inboxId",
        attachment_id: "attachmentId",
        request_options: {
          additional_headers: {
            "X-Test-Id" => "attachments.download.5"
          }
        }
      )
    end

    assert_equal 500, error.code
    assert_equal JSON.parse('{"type":"type","title":"title","status":599,"code":"code","requestId":"requestId"}'), JSON.parse(error.message)

    verify_request_count(
      test_id: test_id,
      method: "GET",
      url_path: "/v1/inboxes/inboxId/attachments/attachmentId/download",
      query_params: nil,
      expected: 1
    )
  end
end
