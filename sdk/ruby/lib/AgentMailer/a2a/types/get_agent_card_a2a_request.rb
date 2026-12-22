# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class GetAgentCardA2ARequest < Internal::Types::Model
        field :handle, -> { String }, optional: false, nullable: false

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
