# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class MessageComposeCcItem < Internal::Types::Model
      extend AgentMailer::Internal::Types::Union

      member -> { String }

      member -> { AgentMailer::Types::MessageComposeCcItemAddress }
    end
  end
end
