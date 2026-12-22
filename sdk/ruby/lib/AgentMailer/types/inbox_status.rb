# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module InboxStatus
      extend AgentMailer::Internal::Types::Enum

      PROVISIONING = "provisioning"
      ACTIVE = "active"
      FAILED = "failed"
    end
  end
end
