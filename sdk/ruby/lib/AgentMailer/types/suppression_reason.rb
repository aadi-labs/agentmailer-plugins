# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module SuppressionReason
      extend AgentMailer::Internal::Types::Enum

      HARD_BOUNCE = "hard_bounce"
      COMPLAINT = "complaint"
      MANUAL = "manual"
    end
  end
end
