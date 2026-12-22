# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class A2AContextRename < Internal::Types::Model
        field :context_id, -> { String }, optional: false, nullable: false, api_name: "contextId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :name, -> { String }, optional: false, nullable: false
      end
    end
  end
end
