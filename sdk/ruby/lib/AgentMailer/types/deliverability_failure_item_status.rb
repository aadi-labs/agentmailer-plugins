# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module DeliverabilityFailureItemStatus
      extend AgentMailer::Internal::Types::Enum

      BOUNCED = "bounced"
      COMPLAINED = "complained"
      REJECTED = "rejected"
    end
  end
end
