# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Suppressions
    module Types
      module ListSuppressionsRequestReason
        extend AgentMailer::Internal::Types::Enum

        HARD_BOUNCE = "hard_bounce"
        COMPLAINT = "complaint"
        MANUAL = "manual"
      end
    end
  end
end
