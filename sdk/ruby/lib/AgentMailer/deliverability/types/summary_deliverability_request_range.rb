# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Deliverability
    module Types
      module SummaryDeliverabilityRequestRange
        extend AgentMailer::Internal::Types::Enum

        SEVEN_D = "7d"
        THIRTY_D = "30d"
        NINETY_D = "90d"
      end
    end
  end
end
