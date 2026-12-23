# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class DeliverabilityFailureItem < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :message_id, -> { String }, optional: false, nullable: false, api_name: "messageId"

      field :inbox_id, -> { String }, optional: false, nullable: false, api_name: "inboxId"

      field :status, -> { AgentMailer::Types::DeliverabilityFailureItemStatus }, optional: false, nullable: false

      field :recipient_email, -> { String }, optional: false, nullable: false, api_name: "recipientEmail"

      field :recipient_domain, -> { String }, optional: false, nullable: false, api_name: "recipientDomain"

      field :bounce_type, -> { String }, optional: false, nullable: true, api_name: "bounceType"

      field :bounce_sub_type, -> { String }, optional: false, nullable: true, api_name: "bounceSubType"

      field :smtp_status, -> { String }, optional: false, nullable: true, api_name: "smtpStatus"

      field :diagnostic_code, -> { String }, optional: false, nullable: true, api_name: "diagnosticCode"

      field :feedback_type, -> { String }, optional: false, nullable: true, api_name: "feedbackType"

      field :occurred_at, -> { String }, optional: false, nullable: false, api_name: "occurredAt"
    end
  end
end
