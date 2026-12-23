# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class DeliverabilityDomainBreakdown < Internal::Types::Model
      field :domain, -> { String }, optional: false, nullable: false

      field :total_events, -> { Integer }, optional: false, nullable: false, api_name: "totalEvents"

      field :delivered, -> { Integer }, optional: false, nullable: false

      field :bounced, -> { Integer }, optional: false, nullable: false

      field :hard_bounced, -> { Integer }, optional: false, nullable: false, api_name: "hardBounced"

      field :soft_bounced, -> { Integer }, optional: false, nullable: false, api_name: "softBounced"

      field :complained, -> { Integer }, optional: false, nullable: false

      field :rejected, -> { Integer }, optional: false, nullable: false

      field :delivery_rate, -> { Float }, optional: false, nullable: false, api_name: "deliveryRate"

      field :bounce_rate, -> { Float }, optional: false, nullable: false, api_name: "bounceRate"

      field :top_diagnostic_code, -> { String }, optional: false, nullable: true, api_name: "topDiagnosticCode"
    end
  end
end
