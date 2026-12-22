# frozen_string_literal: true

module AgentMailer
  module Webhooks
    module Types
      class WebhookTestRequest < Internal::Types::Model
        field :webhook_id, -> { String }, optional: false, nullable: false, api_name: "webhookId"

        field :event_type, -> { AgentMailer::Webhooks::Types::WebhookTestRequestEventType }, optional: true, nullable: false, api_name: "eventType"
      end
    end
  end
end
