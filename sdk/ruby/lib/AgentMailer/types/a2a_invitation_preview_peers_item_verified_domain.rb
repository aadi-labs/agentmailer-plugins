# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AInvitationPreviewPeersItemVerifiedDomain < Internal::Types::Model
      field :domain, -> { String }, optional: true, nullable: false

      field :verified, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
