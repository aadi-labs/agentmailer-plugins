# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class PeerResolutionEmail < Internal::Types::Model
      field :available, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :reachable, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :address, -> { String }, optional: false, nullable: true

      field :reason, -> { String }, optional: true, nullable: true
    end
  end
end
