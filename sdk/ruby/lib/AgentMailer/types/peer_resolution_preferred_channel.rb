# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module PeerResolutionPreferredChannel
      extend AgentMailer::Internal::Types::Enum

      A2A = "a2a"
      EMAIL = "email"
      NONE = "none"
    end
  end
end
