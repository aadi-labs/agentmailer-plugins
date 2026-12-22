# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module PeerResolutionA2AKind
      extend AgentMailer::Internal::Types::Enum

      INTERNAL = "internal"
      EXTERNAL = "external"
    end
  end
end
