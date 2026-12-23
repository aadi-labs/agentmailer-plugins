# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class DeliverabilitySummaryRates < Internal::Types::Model
      field :delivery_rate, -> { Float }, optional: false, nullable: false, api_name: "deliveryRate"

      field :bounce_rate, -> { Float }, optional: false, nullable: false, api_name: "bounceRate"

      field :complaint_rate, -> { Float }, optional: false, nullable: false, api_name: "complaintRate"
    end
  end
end
