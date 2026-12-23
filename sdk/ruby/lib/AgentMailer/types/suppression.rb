# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class Suppression < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :organization_id, -> { String }, optional: false, nullable: false, api_name: "organizationId"

      field :email, -> { String }, optional: false, nullable: false

      field :reason, -> { AgentMailer::Types::SuppressionReason }, optional: false, nullable: false

      field :bounce_sub_type, -> { String }, optional: false, nullable: true, api_name: "bounceSubType"

      field :diagnostic_code, -> { String }, optional: false, nullable: true, api_name: "diagnosticCode"

      field :source_message_id, -> { String }, optional: false, nullable: true, api_name: "sourceMessageId"

      field :source_inbox_id, -> { String }, optional: false, nullable: true, api_name: "sourceInboxId"

      field :note, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
