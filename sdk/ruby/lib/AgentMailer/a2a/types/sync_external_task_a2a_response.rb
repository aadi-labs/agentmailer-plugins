# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class SyncExternalTaskA2AResponse < Internal::Types::Model
        field :task, -> { AgentMailer::Types::A2AUnifiedTask }, optional: false, nullable: false
      end
    end
  end
end
