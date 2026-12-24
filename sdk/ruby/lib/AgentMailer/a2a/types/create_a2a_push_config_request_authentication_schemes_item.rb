# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      module CreateA2APushConfigRequestAuthenticationSchemesItem
        extend AgentMailer::Internal::Types::Enum

        BEARER = "Bearer"
        BASIC = "Basic"
      end
    end
  end
end
