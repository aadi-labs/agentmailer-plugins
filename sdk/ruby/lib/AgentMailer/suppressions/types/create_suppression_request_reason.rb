# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Suppressions
    module Types
      module CreateSuppressionRequestReason
        extend AgentMailer::Internal::Types::Enum

        MANUAL = "manual"
      end
    end
  end
end
