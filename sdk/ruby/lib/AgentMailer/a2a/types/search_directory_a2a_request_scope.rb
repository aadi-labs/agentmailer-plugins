# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      module SearchDirectoryA2ARequestScope
        extend AgentMailer::Internal::Types::Enum

        PUBLIC = "public"
        ORG = "org"
      end
    end
  end
end
