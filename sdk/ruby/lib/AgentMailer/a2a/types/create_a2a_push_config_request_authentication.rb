# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class CreateA2APushConfigRequestAuthentication < Internal::Types::Model
        field :schemes, -> { Internal::Types::Array[AgentMailer::A2A::Types::CreateA2APushConfigRequestAuthenticationSchemesItem] }, optional: false, nullable: false

        field :credentials, -> { String }, optional: true, nullable: false
      end
    end
  end
end
