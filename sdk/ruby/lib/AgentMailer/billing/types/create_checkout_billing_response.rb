# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Billing
    module Types
      class CreateCheckoutBillingResponse < Internal::Types::Model
        field :url, -> { String }, optional: false, nullable: false
      end
    end
  end
end
