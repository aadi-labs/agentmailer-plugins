# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class A2AAgentProfileSettings < Internal::Types::Model
        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :name, -> { String }, optional: true, nullable: false

        field :description, -> { String }, optional: true, nullable: false

        field :skills, -> { Internal::Types::Array[AgentMailer::A2A::Types::A2AAgentProfileSettingsSkillsItem] }, optional: true, nullable: false
      end
    end
  end
end
