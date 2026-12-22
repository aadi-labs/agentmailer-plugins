# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Messages
    module Types
      module ListMessagesRequestDirection
        extend AgentMailer::Internal::Types::Enum

        INBOUND = "inbound"
        OUTBOUND = "outbound"
      end
    end
  end
end
