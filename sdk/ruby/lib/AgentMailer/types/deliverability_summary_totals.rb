# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class DeliverabilitySummaryTotals < Internal::Types::Model
      field :outbound_sent, -> { Integer }, optional: false, nullable: false, api_name: "outboundSent"

      field :outbound_delivered, -> { Integer }, optional: false, nullable: false, api_name: "outboundDelivered"

      field :bounced, -> { Integer }, optional: false, nullable: false

      field :hard_bounced, -> { Integer }, optional: false, nullable: false, api_name: "hardBounced"

      field :soft_bounced, -> { Integer }, optional: false, nullable: false, api_name: "softBounced"

      field :complained, -> { Integer }, optional: false, nullable: false

      field :rejected, -> { Integer }, optional: false, nullable: false

      field :suppressed_count, -> { Integer }, optional: false, nullable: false, api_name: "suppressedCount"
    end
  end
end
