# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class SmartLabelPreviewSample < Internal::Types::Model
      field :message_id, -> { String }, optional: false, nullable: false, api_name: "messageId"

      field :thread_id, -> { String }, optional: false, nullable: false, api_name: "threadId"

      field :inbox_id, -> { String }, optional: false, nullable: false, api_name: "inboxId"

      field :inbox_address, -> { String }, optional: false, nullable: false, api_name: "inboxAddress"

      field :subject, -> { String }, optional: false, nullable: false

      field :from, -> { String }, optional: false, nullable: false

      field :snippet, -> { String }, optional: false, nullable: false

      field :received_at, -> { String }, optional: false, nullable: false, api_name: "receivedAt"

      field :probability, -> { Float }, optional: false, nullable: false

      field :confidence_percent, -> { Integer }, optional: false, nullable: false, api_name: "confidencePercent"

      field :matched, -> { Internal::Types::Boolean }, optional: false, nullable: false
    end
  end
end
