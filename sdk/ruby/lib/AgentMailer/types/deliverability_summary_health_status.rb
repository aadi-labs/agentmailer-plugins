# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module DeliverabilitySummaryHealthStatus
      extend AgentMailer::Internal::Types::Enum

      HEALTHY = "healthy"
      WARNING = "warning"
      CRITICAL = "critical"
    end
  end
end
