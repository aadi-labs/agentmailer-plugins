# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class PeerResolution < Internal::Types::Model
      field :preferred_channel, -> { AgentMailer::Types::PeerResolutionPreferredChannel }, optional: false, nullable: false, api_name: "preferredChannel"

      field :a2a, -> { AgentMailer::Types::PeerResolutionA2A }, optional: false, nullable: true

      field :email, -> { AgentMailer::Types::PeerResolutionEmail }, optional: false, nullable: true

      field :contact, -> { AgentMailer::Types::PeerResolutionContact }, optional: false, nullable: true
    end
  end
end
