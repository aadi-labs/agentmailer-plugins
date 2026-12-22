# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class PeerResolutionA2A < Internal::Types::Model
      field :available, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :reachable, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :kind, -> { AgentMailer::Types::PeerResolutionA2AKind }, optional: false, nullable: true

      field :handle, -> { String }, optional: false, nullable: true

      field :card_url, -> { String }, optional: false, nullable: true, api_name: "cardUrl"

      field :verified_domain, -> { String }, optional: false, nullable: true, api_name: "verifiedDomain"

      field :reason, -> { String }, optional: true, nullable: true
    end
  end
end
