# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class GetContextA2AResponse < Internal::Types::Model
        field :context, -> { AgentMailer::Types::A2AContextDetail }, optional: false, nullable: false
      end
    end
  end
end
