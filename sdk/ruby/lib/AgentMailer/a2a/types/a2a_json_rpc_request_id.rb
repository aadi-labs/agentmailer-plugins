# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class A2AJsonRpcRequestId < Internal::Types::Model
        extend AgentMailer::Internal::Types::Union

        member -> { String }

        member -> { Float }
      end
    end
  end
end
