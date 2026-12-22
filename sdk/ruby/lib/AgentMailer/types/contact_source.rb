# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module ContactSource
      extend AgentMailer::Internal::Types::Enum

      MANUAL = "manual"
      INBOUND_EMAIL = "inbound_email"
    end
  end
end
