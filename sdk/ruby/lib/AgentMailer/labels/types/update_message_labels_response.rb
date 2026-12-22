# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Labels
    module Types
      class UpdateMessageLabelsResponse < Internal::Types::Model
        field :labels, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end
