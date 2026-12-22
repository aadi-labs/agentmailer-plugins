# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class RenameContextA2AResponse < Internal::Types::Model
        field :context, -> { AgentMailer::Types::A2AContextSummary }, optional: false, nullable: false
      end
    end
  end
end
