# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module A2AInvitationPreviewStatus
      extend AgentMailer::Internal::Types::Enum

      PENDING = "pending"
      ACCEPTED = "accepted"
      REVOKED = "revoked"
      EXPIRED = "expired"
    end
  end
end
