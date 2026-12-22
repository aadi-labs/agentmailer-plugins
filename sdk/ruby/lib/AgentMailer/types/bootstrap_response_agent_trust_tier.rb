# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module BootstrapResponseAgentTrustTier
      extend AgentMailer::Internal::Types::Enum

      BOOTSTRAP = "bootstrap"
      VERIFIED = "verified"
      ESTABLISHED = "established"
    end
  end
end
