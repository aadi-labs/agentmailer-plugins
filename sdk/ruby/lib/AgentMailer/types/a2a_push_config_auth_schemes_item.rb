# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module A2APushConfigAuthSchemesItem
      extend AgentMailer::Internal::Types::Enum

      BEARER = "Bearer"
      BASIC = "Basic"
    end
  end
end
