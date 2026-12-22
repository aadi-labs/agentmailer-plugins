# frozen_string_literal: true

module AgentMailer
  module Messages
    class Client
      # @param client [AgentMailer::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # List or search messages
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [Integer, nil] :limit
      # @option params [String, nil] :page_token
      # @option params [String, nil] :thread_id
      # @option params [String, nil] :label
      # @option params [String, nil] :query
      # @option params [String, nil] :before
      # @option params [String, nil] :after
      # @option params [AgentMailer::Messages::Types::ListMessagesRequestDirection, nil] :direction
      # @option params [Boolean, nil] :unread_only
      # @option params [Boolean, nil] :starred_only
      # @option params [Boolean, nil] :include_archived
      #
      # @example
      #   client.messages.list(inbox_id: "inboxId")
      #
      # @return [AgentMailer::Messages::Types::ListMessagesResponse]
      def list(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page_token"] = params[:page_token] if params.key?(:page_token)
        query_params["thread_id"] = params[:thread_id] if params.key?(:thread_id)
        query_params["label"] = params[:label] if params.key?(:label)
        query_params["query"] = params[:query] if params.key?(:query)
        query_params["before"] = params[:before] if params.key?(:before)
        query_params["after"] = params[:after] if params.key?(:after)
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["unread_only"] = params[:unread_only] if params.key?(:unread_only)
        query_params["starred_only"] = params[:starred_only] if params.key?(:starred_only)
        query_params["include_archived"] = params[:include_archived] if params.key?(:include_archived)

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages",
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
          (response.body.to_s.empty? ? nil : AgentMailer::Messages::Types::ListMessagesResponse.load(response.body))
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

      # Send a message
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Types::MessageCompose]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :idempotency_key
      #
      # @example
      #   client.messages.send_(
      #     inbox_id: "inboxId",
      #     idempotency_key: "Idempotency-Key",
      #     to: ["to"]
      #   )
      #
      # @return [AgentMailer::Messages::Types::SendMessagesResponse]
      def send_(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[inbox_id]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] unless params[:idempotency_key].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages/send",
          headers: headers,
          body: AgentMailer::Types::MessageCompose.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Messages::Types::SendMessagesResponse.load(response.body))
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

      # Get a message
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :message_id
      #
      # @example
      #   client.messages.get(
      #     inbox_id: "inboxId",
      #     message_id: "messageId"
      #   )
      #
      # @return [AgentMailer::Messages::Types::GetMessagesResponse]
      def get(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages/#{URI.encode_uri_component(params[:message_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Messages::Types::GetMessagesResponse.load(response.body))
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

      # Delete a message
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :message_id
      #
      # @example
      #   client.messages.delete(
      #     inbox_id: "inboxId",
      #     message_id: "messageId"
      #   )
      #
      # @return [untyped]
      def delete(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages/#{URI.encode_uri_component(params[:message_id].to_s)}",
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

      # Update message read, star, or archive state
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Messages::Types::MessageStateUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :message_id
      #
      # @example
      #   client.messages.update_state(
      #     inbox_id: "inboxId",
      #     message_id: "messageId"
      #   )
      #
      # @return [AgentMailer::Messages::Types::UpdateStateMessagesResponse]
      def update_state(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::Messages::Types::MessageStateUpdate.new(params).to_h
        non_body_param_names = %w[inboxId messageId]
        body = request_data.except(*non_body_param_names)

        headers = { "Idempotency-Key" => AgentMailer::Internal::IdempotencyKey.generate }
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages/#{URI.encode_uri_component(params[:message_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : AgentMailer::Messages::Types::UpdateStateMessagesResponse.load(response.body))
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

      # Reply to a message
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Types::ReplyCompose]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :message_id
      # @option params [String] :idempotency_key
      #
      # @example
      #   client.messages.reply(
      #     inbox_id: "inboxId",
      #     message_id: "messageId",
      #     idempotency_key: "Idempotency-Key"
      #   )
      #
      # @return [AgentMailer::Messages::Types::ReplyMessagesResponse]
      def reply(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[inbox_id message_id]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] unless params[:idempotency_key].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages/#{URI.encode_uri_component(params[:message_id].to_s)}/reply",
          headers: headers,
          body: AgentMailer::Types::ReplyCompose.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Messages::Types::ReplyMessagesResponse.load(response.body))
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

      # Reply all to a message
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Types::ReplyCompose]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :message_id
      # @option params [String] :idempotency_key
      #
      # @example
      #   client.messages.reply_all(
      #     inbox_id: "inboxId",
      #     message_id: "messageId",
      #     idempotency_key: "Idempotency-Key"
      #   )
      #
      # @return [AgentMailer::Messages::Types::ReplyAllMessagesResponse]
      def reply_all(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[inbox_id message_id]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] unless params[:idempotency_key].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages/#{URI.encode_uri_component(params[:message_id].to_s)}/reply-all",
          headers: headers,
          body: AgentMailer::Types::ReplyCompose.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Messages::Types::ReplyAllMessagesResponse.load(response.body))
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

      # Forward a message
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::Types::MessageCompose]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :inbox_id
      # @option params [String] :message_id
      # @option params [String] :idempotency_key
      #
      # @example
      #   client.messages.forward(
      #     inbox_id: "inboxId",
      #     message_id: "messageId",
      #     idempotency_key: "Idempotency-Key",
      #     to: ["to"]
      #   )
      #
      # @return [AgentMailer::Messages::Types::ForwardMessagesResponse]
      def forward(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        path_param_names = %i[inbox_id message_id]
        body_params = params.except(*path_param_names)

        headers = {}
        headers["Idempotency-Key"] = params[:idempotency_key] unless params[:idempotency_key].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/inboxes/#{URI.encode_uri_component(params[:inbox_id].to_s)}/messages/#{URI.encode_uri_component(params[:message_id].to_s)}/forward",
          headers: headers,
          body: AgentMailer::Types::MessageCompose.new(body_params).to_h,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Messages::Types::ForwardMessagesResponse.load(response.body))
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
