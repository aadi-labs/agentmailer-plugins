# frozen_string_literal: true

module AgentMailer
  module Drafts
    module Types
      class DraftSend < Internal::Types::Model
        field :inbox_id, -> { String }, optional: false, nullable: false, api_name: "inboxId"

        field :draft_id, -> { String }, optional: false, nullable: false, api_name: "draftId"

        field :idempotency_key, -> { String }, optional: false, nullable: false, api_name: "Idempotency-Key"

        field :expected_version, -> { Integer }, optional: true, nullable: false, api_name: "expectedVersion"
      end
    end
  end
end
