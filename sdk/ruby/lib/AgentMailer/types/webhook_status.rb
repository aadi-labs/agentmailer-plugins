# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module WebhookStatus
      extend AgentMailer::Internal::Types::Enum

      ENABLED = "enabled"
      DISABLED = "disabled"
    end
  end
end
