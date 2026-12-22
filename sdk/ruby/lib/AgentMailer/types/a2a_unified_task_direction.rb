# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module A2AUnifiedTaskDirection
      extend AgentMailer::Internal::Types::Enum

      INBOUND = "inbound"
      OUTBOUND = "outbound"
    end
  end
end
