# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class ThreadStateUpdateResultThreadParticipantsItem < Internal::Types::Model
      extend AgentMailer::Internal::Types::Union

      member -> { String }

      member -> { AgentMailer::Types::ThreadStateUpdateResultThreadParticipantsItemAddress }
    end
  end
end
