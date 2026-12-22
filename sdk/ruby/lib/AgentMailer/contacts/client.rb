# frozen_string_literal: true

module AgentMailer
  module Contacts
    class Client
      # @param client [AgentMailer::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # List visible confirmed contacts
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :q
      # @option params [Integer, nil] :limit
      # @option params [String, nil] :page_token
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.contacts.list
      #
      # @return [AgentMailer::Contacts::Types::ListContactsResponse]
      def list(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["q"] = params[:q] if params.key?(:q)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["pageToken"] = params[:page_token] if params.key?(:page_token)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/contacts",
          headers: headers,
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Contacts::Types::ListContactsResponse.load(response.body))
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

      # Create a confirmed contact
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Contacts::Types::ContactCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.contacts.create
      #
      # @return [AgentMailer::Contacts::Types::CreateContactsResponse]
      def create(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::Contacts::Types::ContactCreate.new(params).to_h
        non_body_param_names = %w[AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/contacts",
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
          (response.body.to_s.empty? ? nil : AgentMailer::Contacts::Types::CreateContactsResponse.load(response.body))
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

      # Reverse-lookup visible contacts
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :email
      # @option params [String, nil] :email_contains
      # @option params [String, nil] :email_domain
      # @option params [String, nil] :a2a_handle
      # @option params [String, nil] :a2a_card_url
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.contacts.lookup
      #
      # @return [AgentMailer::Contacts::Types::LookupContactsResponse]
      def lookup(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["email"] = params[:email] if params.key?(:email)
        query_params["emailContains"] = params[:email_contains] if params.key?(:email_contains)
        query_params["emailDomain"] = params[:email_domain] if params.key?(:email_domain)
        query_params["a2aHandle"] = params[:a2a_handle] if params.key?(:a2a_handle)
        query_params["a2aCardUrl"] = params[:a2a_card_url] if params.key?(:a2a_card_url)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/contacts/lookup",
          headers: headers,
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Contacts::Types::LookupContactsResponse.load(response.body))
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

      # Get a visible confirmed contact
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :contact_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.contacts.get(contact_id: "contactId")
      #
      # @return [AgentMailer::Contacts::Types::GetContactsResponse]
      def get(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/contacts/#{URI.encode_uri_component(params[:contact_id].to_s)}",
          headers: headers,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Contacts::Types::GetContactsResponse.load(response.body))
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

      # Update a contact profile or channel deltas
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Contacts::Types::ContactAgentUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :contact_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.contacts.update(contact_id: "contactId")
      #
      # @return [AgentMailer::Contacts::Types::UpdateContactsResponse]
      def update(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::Contacts::Types::ContactAgentUpdate.new(params).to_h
        non_body_param_names = %w[contactId AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "v1/contacts/#{URI.encode_uri_component(params[:contact_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : AgentMailer::Contacts::Types::UpdateContactsResponse.load(response.body))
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
