# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Lists
    module Types
      module ListCreateKind
        extend AgentMailer::Internal::Types::Enum

        ALLOW = "allow"
        BLOCK = "block"
      end
    end
  end
end
