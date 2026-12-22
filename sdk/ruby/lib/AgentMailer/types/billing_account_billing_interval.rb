# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module BillingAccountBillingInterval
      extend AgentMailer::Internal::Types::Enum

      MONTH = "month"
      YEAR = "year"
    end
  end
end
