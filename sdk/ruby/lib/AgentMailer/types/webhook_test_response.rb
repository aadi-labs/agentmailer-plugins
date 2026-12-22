# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class WebhookTestResponse < Internal::Types::Model
      field :delivery_id, -> { String }, optional: false, nullable: false, api_name: "deliveryId"

      field :event_type, -> { AgentMailer::Types::WebhookTestResponseEventType }, optional: false, nullable: false, api_name: "eventType"

      field :sent_at, -> { String }, optional: false, nullable: false, api_name: "sentAt"
    end
  end
end
