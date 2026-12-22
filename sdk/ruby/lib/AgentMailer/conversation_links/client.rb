# frozen_string_literal: true

module AgentMailer
  module ConversationLinks
    class Client
      # @param client [AgentMailer::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Requires messages:read or a2a:read.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :thread_id
      # @option params [String, nil] :context_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.conversation_links.list
      #
      # @return [AgentMailer::ConversationLinks::Types::ListConversationLinksResponse]
      def list(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["threadId"] = params[:thread_id] if params.key?(:thread_id)
        query_params["contextId"] = params[:context_id] if params.key?(:context_id)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/conversation-links",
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
          (response.body.to_s.empty? ? nil : AgentMailer::ConversationLinks::Types::ListConversationLinksResponse.load(response.body))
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

      # Requires both messages:write and a2a:read.
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::ConversationLinks::Types::ConversationLinkCreate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.conversation_links.create(
      #     email_thread_id: "emailThreadId",
      #     a2a_context_id: "a2aContextId"
      #   )
      #
      # @return [AgentMailer::ConversationLinks::Types::CreateConversationLinksResponse]
      def create(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::ConversationLinks::Types::ConversationLinkCreate.new(params).to_h
        non_body_param_names = %w[AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/conversation-links",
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
          (response.body.to_s.empty? ? nil : AgentMailer::ConversationLinks::Types::CreateConversationLinksResponse.load(response.body))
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

      # Delete a conversation link
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :link_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.conversation_links.delete(link_id: "linkId")
      #
      # @return [untyped]
      def delete(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v1/conversation-links/#{URI.encode_uri_component(params[:link_id].to_s)}",
          headers: headers,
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
    end
  end
end
