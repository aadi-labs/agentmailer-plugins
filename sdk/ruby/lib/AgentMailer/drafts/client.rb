# frozen_string_literal: true

module AgentMailer
  module Drafts
    class Client
      # @param client [AgentMailer::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # List drafts
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      #
      # @example
      #   client.drafts.list(inbox_id: "inboxId")
      #
      # @return [AgentMailer::Drafts::Types::ListDraftsResponse]
      def list(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/drafts",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Drafts::Types::ListDraftsResponse.load(response.body))
        else
          error_class = AgentMailer::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            400 => AgentMailer::Types::Error,
            401 => AgentMailer::Types::Error,
            403 => AgentMailer::Types::Error,
            429 => AgentMailer::Types::Error,
            500 => AgentMailer::Types::Error
          }
          error_body = AgentMailer::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Create a draft
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Drafts::Types::DraftCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      #
      # @example
      #   client.drafts.create(inbox_id: "inboxId")
      #
      # @return [AgentMailer::Drafts::Types::CreateDraftsResponse]
      def create(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::Drafts::Types::DraftCreate.new(params).to_h
        non_body_param_names = %w[inboxId]
        body = request_data.except(*non_body_param_names)

        headers = { "Idempotency-Key" => AgentMailer::Internal::IdempotencyKey.generate }
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/drafts",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Drafts::Types::CreateDraftsResponse.load(response.body))
        else
          error_class = AgentMailer::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            400 => AgentMailer::Types::Error,
            401 => AgentMailer::Types::Error,
            403 => AgentMailer::Types::Error,
            429 => AgentMailer::Types::Error,
            500 => AgentMailer::Types::Error
          }
          error_body = AgentMailer::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Get a draft
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :draft_id
      #
      # @example
      #   client.drafts.get(
      #     inbox_id: "inboxId",
      #     draft_id: "draftId"
      #   )
      #
      # @return [AgentMailer::Drafts::Types::GetDraftsResponse]
      def get(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/drafts/#{URI.encode_uri_component(params[:draft_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Drafts::Types::GetDraftsResponse.load(response.body))
        else
          error_class = AgentMailer::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            400 => AgentMailer::Types::Error,
            401 => AgentMailer::Types::Error,
            403 => AgentMailer::Types::Error,
            429 => AgentMailer::Types::Error,
            500 => AgentMailer::Types::Error
          }
          error_body = AgentMailer::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Delete a draft
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :draft_id
      #
      # @example
      #   client.drafts.delete(
      #     inbox_id: "inboxId",
      #     draft_id: "draftId"
      #   )
      #
      # @return [untyped]
      def delete(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/drafts/#{URI.encode_uri_component(params[:draft_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        return if code.between?(200, 299)

        error_class = AgentMailer::Errors::ResponseError.subclass_for_code(code)
        error_types = {
          400 => AgentMailer::Types::Error,
          401 => AgentMailer::Types::Error,
          403 => AgentMailer::Types::Error,
          429 => AgentMailer::Types::Error,
          500 => AgentMailer::Types::Error
        }
        error_body = AgentMailer::Errors::ResponseError.load_error_body(code, response.body, error_types)
        raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
      end

      # Update a draft
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Drafts::Types::DraftUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :draft_id
      #
      # @example
      #   client.drafts.update(
      #     inbox_id: "inboxId",
      #     draft_id: "draftId"
      #   )
      #
      # @return [AgentMailer::Drafts::Types::UpdateDraftsResponse]
      def update(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::Drafts::Types::DraftUpdate.new(params).to_h
        non_body_param_names = %w[inboxId draftId]
        body = request_data.except(*non_body_param_names)

        headers = { "Idempotency-Key" => AgentMailer::Internal::IdempotencyKey.generate }
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/drafts/#{URI.encode_uri_component(params[:draft_id].to_s)}",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Drafts::Types::UpdateDraftsResponse.load(response.body))
        else
          error_class = AgentMailer::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            400 => AgentMailer::Types::Error,
            401 => AgentMailer::Types::Error,
            403 => AgentMailer::Types::Error,
            429 => AgentMailer::Types::Error,
            500 => AgentMailer::Types::Error
          }
          error_body = AgentMailer::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end

      # Send a draft
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Drafts::Types::DraftSend]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :draft_id
      # @option params [String] :idempotency_key
      #
      # @example
      #   client.drafts.send_(
      #     inbox_id: "inboxId",
      #     draft_id: "draftId",
      #     idempotency_key: "Idempotency-Key"
      #   )
      #
      # @return [AgentMailer::Drafts::Types::SendDraftsResponse]
      def send_(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::Drafts::Types::DraftSend.new(params).to_h
        non_body_param_names = %w[inboxId draftId Idempotency-Key]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] unless params[:idempotency_key].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/drafts/#{URI.encode_uri_component(params[:draft_id].to_s)}/send",
          headers: headers,
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Drafts::Types::SendDraftsResponse.load(response.body))
        else
          error_class = AgentMailer::Errors::ResponseError.subclass_for_code(code)
          error_types = {
            400 => AgentMailer::Types::Error,
            401 => AgentMailer::Types::Error,
            403 => AgentMailer::Types::Error,
            429 => AgentMailer::Types::Error,
            500 => AgentMailer::Types::Error
          }
          error_body = AgentMailer::Errors::ResponseError.load_error_body(code, response.body, error_types)
          raise error_class.new(response.body, code: code, body: error_body, headers: response.to_hash)
        end
      end
    end
  end
end
