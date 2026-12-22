# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      module ListContextsA2ARequestDirection
        extend AgentMailer::Internal::Types::Enum

        INBOUND = "inbound"
        OUTBOUND = "outbound"
        BOTH = "both"
      end
    end
  end
end
