# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Suppressions
    module Types
      class ListSuppressionsResponse < Internal::Types::Model
        field :suppressions, -> { Internal::Types::Array[AgentMailer::Types::Suppression] }, optional: false, nullable: false

        field :next_cursor, -> { String }, optional: true, nullable: false, api_name: "nextCursor"
      end
    end
  end
end
