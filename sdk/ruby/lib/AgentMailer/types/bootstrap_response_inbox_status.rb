# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module BootstrapResponseInboxStatus
      extend AgentMailer::Internal::Types::Enum

      ACTIVE = "active"
    end
  end
end
