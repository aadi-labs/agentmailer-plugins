# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class DeliverabilitySummary < Internal::Types::Model
      field :scope, -> { AgentMailer::Types::DeliverabilitySummaryScope }, optional: false, nullable: false

      field :range, -> { AgentMailer::Types::DeliverabilitySummaryRange }, optional: false, nullable: false

      field :health_status, -> { AgentMailer::Types::DeliverabilitySummaryHealthStatus }, optional: false, nullable: false, api_name: "healthStatus"

      field :rates, -> { AgentMailer::Types::DeliverabilitySummaryRates }, optional: false, nullable: false

      field :totals, -> { AgentMailer::Types::DeliverabilitySummaryTotals }, optional: false, nullable: false

      field :domains, -> { Internal::Types::Array[AgentMailer::Types::DeliverabilityDomainBreakdown] }, optional: false, nullable: false

      field :recent_failures, -> { Internal::Types::Array[AgentMailer::Types::DeliverabilityFailureItem] }, optional: false, nullable: false, api_name: "recentFailures"
    end
  end
end
