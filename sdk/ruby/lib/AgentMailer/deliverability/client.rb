# frozen_string_literal: true

module AgentMailer
  module Deliverability
    class Client
      # @param client [AgentMailer::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Get outbound deliverability health summary
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :pod_id
      # @option params [String, nil] :inbox_id
      # @option params [AgentMailer::Deliverability::Types::SummaryDeliverabilityRequestRange, nil] :range
      #
      # @example
      #   client.deliverability.summary
      #
      # @return [AgentMailer::Types::DeliverabilitySummary]
      def summary(request_options: {}, **params)
        params = AgentMailer::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["podId"] = params[:pod_id] if params.key?(:pod_id)
        query_params["inboxId"] = params[:inbox_id] if params.key?(:inbox_id)
        query_params["range"] = params[:range] if params.key?(:range)

        request = AgentMailer::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/deliverability",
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
          (response.body.to_s.empty? ? nil : AgentMailer::Types::DeliverabilitySummary.load(response.body))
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
