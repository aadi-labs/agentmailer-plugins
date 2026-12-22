# frozen_string_literal: true

module AgentMailer
  module Peers
    class Client
      # @param client [AgentMailer::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Requires a2a:read or messages:read. Resolving by contactId additionally requires contacts:read.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :email
      # @option params [String, nil] :handle
      # @option params [String, nil] :contact_id
      # @option params [String, nil] :inbox_id
      # @option params [String, nil] :agent_mailer_identity
      #
      # @example
      #   client.peers.resolve
      #
      # @return [AgentMailer::Types::PeerResolution]
      def resolve(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["email"] = params[:email] if params.key?(:email)
        query_params["handle"] = params[:handle] if params.key?(:handle)
        query_params["contactId"] = params[:contact_id] if params.key?(:contact_id)
        query_params["inboxId"] = params[:inbox_id] if params.key?(:inbox_id)

        headers = {}
        headers["AgentMailer-Identity"] = params[:agent_mailer_identity] unless params[:agent_mailer_identity].nil?

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/peers/resolve",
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
          (response.body.to_s.empty? ? nil : AgentMailer::Types::PeerResolution.load(response.body))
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
