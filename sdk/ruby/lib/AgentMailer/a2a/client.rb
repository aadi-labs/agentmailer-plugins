# frozen_string_literal: true

module AgentMailer
  module A2A
    class Client
      # @param client [AgentMailer::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # SendMessage, SendStreamingMessage, CancelTask, CreateTaskPushNotificationConfig (alias
      # SetTaskPushNotificationConfig), and DeleteTaskPushNotificationConfig require a2a:send. GetTask, ListTasks,
      # SubscribeToTask, GetTaskPushNotificationConfig, and ListTaskPushNotificationConfigs require a2a:read. Negotiate
      # A2A-Version: 1.0 on every request. AgentMailer-Identity selects an owned caller identity when needed.
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::A2AJsonRpcRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :handle
      # @option params [AgentMailer::A2A::Types::SendTaskA2ARequestA2AVersion] :a2a_version
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.send_task(
      #     handle: "handle",
      #     a2a_version: "1.0",
      #     jsonrpc: "2.0",
      #     id: nil,
      #     method_: "method"
      #   )
      #
      # @return [Hash[String, Object]]
      def send_task(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::A2AJsonRpcRequest.new(params).to_h
        non_body_param_names = %w[handle A2A-Version AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["A2A-Version"] = params[:a2a_version] unless params[:a2a_version].nil?
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "a2a/#{URI.encode_uri_component(params[:handle].to_s)}",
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
          AgentMailer::Internal::Types::Utils.coerce(Internal::Types::Hash[String, Object], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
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

      # Public identities serve unauthenticated with public caching. Private identities require an admitted Bearer
      # credential and return 404 otherwise.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :handle
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.get_agent_card(handle: "handle")
      #
      # @return [AgentMailer::Types::A2AAgentCard]
      def get_agent_card(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "a2a/#{URI.encode_uri_component(params[:handle].to_s)}/.well-known/agent-card.json",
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
          (response.body.to_s.empty? ? nil : AgentMailer::Types::A2AAgentCard.load(response.body))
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

      # List unified inbound and outbound A2A tasks
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [AgentMailer::A2A::Types::ListTasksA2ARequestDirection, nil] :direction
      # @option params [AgentMailer::A2A::Types::ListTasksA2ARequestState, nil] :state
      # @option params [String, nil] :context_id
      # @option params [String, nil] :peer_handle
      # @option params [Integer, nil] :history_length
      # @option params [Integer, nil] :limit
      # @option params [String, nil] :page_token
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.list_tasks
      #
      # @return [AgentMailer::A2A::Types::ListTasksA2AResponse]
      def list_tasks(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["state"] = params[:state] if params.key?(:state)
        query_params["contextId"] = params[:context_id] if params.key?(:context_id)
        query_params["peerHandle"] = params[:peer_handle] if params.key?(:peer_handle)
        query_params["historyLength"] = params[:history_length] if params.key?(:history_length)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["pageToken"] = params[:page_token] if params.key?(:page_token)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/tasks",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::ListTasksA2AResponse.load(response.body))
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

      # Get an A2A task by ID
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [Integer, nil] :history_length
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.get_task(task_id: "taskId")
      #
      # @return [AgentMailer::A2A::Types::GetTaskA2AResponse]
      def get_task(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["historyLength"] = params[:history_length] if params.key?(:history_length)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::GetTaskA2AResponse.load(response.body))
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

      # Update an assigned A2A task
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::A2ATaskUpdate]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.update_task(
      #     task_id: "taskId",
      #     state: "TASK_STATE_SUBMITTED"
      #   )
      #
      # @return [AgentMailer::A2A::Types::UpdateTaskA2AResponse]
      def update_task(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::A2ATaskUpdate.new(params).to_h
        non_body_param_names = %w[taskId AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::UpdateTaskA2AResponse.load(response.body))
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

      # Refresh an external A2A task from its remote server
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::A2ATaskSync]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [Integer, nil] :history_length
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.sync_external_task(task_id: "taskId")
      #
      # @return [AgentMailer::A2A::Types::SyncExternalTaskA2AResponse]
      def sync_external_task(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::A2ATaskSync.new(params).to_h
        non_body_param_names = %w[taskId historyLength AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["historyLength"] = params[:history_length] if params.key?(:history_length)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}/sync",
          headers: headers,
          query: query_params,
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::SyncExternalTaskA2AResponse.load(response.body))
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

      # Cancel an internal or external A2A task
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::A2ATaskCancel]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.cancel_task(task_id: "taskId")
      #
      # @return [AgentMailer::A2A::Types::CancelTaskA2AResponse]
      def cancel_task(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::A2ATaskCancel.new(params).to_h
        non_body_param_names = %w[taskId AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}/cancel",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::CancelTaskA2AResponse.load(response.body))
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

      # List push notification configurations for an A2A task
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.list_push_configs(task_id: "taskId")
      #
      # @return [AgentMailer::A2A::Types::ListPushConfigsA2AResponse]
      def list_push_configs(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}/push-configs",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::ListPushConfigsA2AResponse.load(response.body))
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

      # Create a push notification configuration for an A2A task
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::CreateA2APushConfigRequest]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.create_push_config(
      #     task_id: "taskId",
      #     url: "url"
      #   )
      #
      # @return [AgentMailer::A2A::Types::CreatePushConfigA2AResponse]
      def create_push_config(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::CreateA2APushConfigRequest.new(params).to_h
        non_body_param_names = %w[taskId AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}/push-configs",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::CreatePushConfigA2AResponse.load(response.body))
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

      # Get a push notification configuration for an A2A task
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [String] :config_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.get_push_config(
      #     task_id: "taskId",
      #     config_id: "configId"
      #   )
      #
      # @return [AgentMailer::A2A::Types::GetPushConfigA2AResponse]
      def get_push_config(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}/push-configs/#{URI.encode_uri_component(params[:config_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::GetPushConfigA2AResponse.load(response.body))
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

      # Delete a push notification configuration for an A2A task
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_id
      # @option params [String] :config_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.delete_push_config(
      #     task_id: "taskId",
      #     config_id: "configId"
      #   )
      #
      # @return [untyped]
      def delete_push_config(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v1/a2a/tasks/#{URI.encode_uri_component(params[:task_id].to_s)}/push-configs/#{URI.encode_uri_component(params[:config_id].to_s)}",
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

      # Search A2A message history
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :q
      # @option params [String, nil] :context_id
      # @option params [String, nil] :task_id
      # @option params [Integer, nil] :limit
      # @option params [String, nil] :page_token
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.search_messages
      #
      # @return [AgentMailer::A2A::Types::SearchMessagesA2AResponse]
      def search_messages(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["q"] = params[:q] if params.key?(:q)
        query_params["contextId"] = params[:context_id] if params.key?(:context_id)
        query_params["taskId"] = params[:task_id] if params.key?(:task_id)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["pageToken"] = params[:page_token] if params.key?(:page_token)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/messages",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::SearchMessagesA2AResponse.load(response.body))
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

      # List named A2A contexts
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [AgentMailer::A2A::Types::ListContextsA2ARequestDirection, nil] :direction
      # @option params [Integer, nil] :limit
      # @option params [String, nil] :page_token
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.list_contexts
      #
      # @return [AgentMailer::A2A::Types::ListContextsA2AResponse]
      def list_contexts(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["pageToken"] = params[:page_token] if params.key?(:page_token)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/contexts",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::ListContextsA2AResponse.load(response.body))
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

      # Get a named A2A context and its tasks
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :context_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.get_context(context_id: "contextId")
      #
      # @return [AgentMailer::A2A::Types::GetContextA2AResponse]
      def get_context(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/contexts/#{URI.encode_uri_component(params[:context_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::GetContextA2AResponse.load(response.body))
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

      # Rename an A2A context
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::A2AContextRename]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :context_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.rename_context(
      #     context_id: "contextId",
      #     name: "name"
      #   )
      #
      # @return [AgentMailer::A2A::Types::RenameContextA2AResponse]
      def rename_context(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::A2AContextRename.new(params).to_h
        non_body_param_names = %w[contextId AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "v1/a2a/contexts/#{URI.encode_uri_component(params[:context_id].to_s)}",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::RenameContextA2AResponse.load(response.body))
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

      # Search the A2A agent directory
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [AgentMailer::A2A::Types::SearchDirectoryA2ARequestScope, nil] :scope
      # @option params [String, nil] :q
      # @option params [String, nil] :verified_domain
      # @option params [Integer, nil] :limit
      # @option params [String, nil] :page_token
      #
      # @example
      #   client.a2a.search_directory
      #
      # @return [AgentMailer::A2A::Types::SearchDirectoryA2AResponse]
      def search_directory(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["scope"] = params[:scope] if params.key?(:scope)
        query_params["q"] = params[:q] if params.key?(:q)
        query_params["verifiedDomain"] = params[:verified_domain] if params.key?(:verified_domain)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["pageToken"] = params[:page_token] if params.key?(:page_token)

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/directory",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::SearchDirectoryA2AResponse.load(response.body))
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

      # Discovers and calls an external HTTPS A2A 1.0 JSONRPC Agent Card with outbound policy and safety screening.
      # Optional remoteAuthorization is forwarded once and never persisted or logged.
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::A2AExternalCall]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.call_external(
      #     target_card_url: "targetCardUrl",
      #     message: {
      #       messageId: "messageId",
      #       role: "ROLE_USER",
      #       parts: [{}]
      #     }
      #   )
      #
      # @return [AgentMailer::A2A::Types::CallExternalA2AResponse]
      def call_external(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::A2AExternalCall.new(params).to_h
        non_body_param_names = %w[AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/a2a/call",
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
          (response.body.to_s.empty? ? nil : AgentMailer::A2A::Types::CallExternalA2AResponse.load(response.body))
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

      # Preview a cross-org A2A connection invitation
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :token
      #
      # @example
      #   client.a2a.preview_invitation(token: "token")
      #
      # @return [AgentMailer::Types::A2AInvitationPreview]
      def preview_invitation(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/a2a/invitations/#{URI.encode_uri_component(params[:token].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise AgentMailer::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : AgentMailer::Types::A2AInvitationPreview.load(response.body))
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

      # Profile metadata only (name, description, skills). Policy settings require workspace admin dashboard routes and
      # return 403 a2a_admin_required on agent credentials.
      #
      # @param request_options [Hash]
      # @param params [AgentMailer::A2A::Types::A2AAgentProfileSettings]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.a2a.update_identity
      #
      # @return [Hash[String, Object]]
      def update_identity(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        request_data = AgentMailer::A2A::Types::A2AAgentProfileSettings.new(params).to_h
        non_body_param_names = %w[AgentMailer-Identity]
        body = request_data.except(*non_body_param_names)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        headers["Idempotency-Key"] = AgentMailer::Internal::IdempotencyKey.generate
        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "PATCH",
          path: "v1/a2a/identity",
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
          AgentMailer::Internal::Types::Utils.coerce(Internal::Types::Hash[String, Object], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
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
