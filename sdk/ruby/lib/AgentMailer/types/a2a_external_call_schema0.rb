# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AExternalCallSchema0 < Internal::Types::Model
      extend AgentMailer::Internal::Types::Union

      member -> { String }

      member -> { Float }

      member -> { Internal::Types::Boolean }

      member -> { Internal::Types::Array[AgentMailer::Types::A2AExternalCallSchema0] }

      member -> { Internal::Types::Hash[String, AgentMailer::Types::A2AExternalCallSchema0] }
    end
  end
end
