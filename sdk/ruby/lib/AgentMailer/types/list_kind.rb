# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module ListKind
      extend AgentMailer::Internal::Types::Enum

      ALLOW = "allow"
      BLOCK = "block"
    end
  end
end
