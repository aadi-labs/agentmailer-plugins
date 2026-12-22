# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class ListTasksA2AResponse < Internal::Types::Model
        field :tasks, -> { Internal::Types::Array[AgentMailer::Types::A2AUnifiedTask] }, optional: false, nullable: false

        field :next_page_token, -> { String }, optional: false, nullable: false, api_name: "nextPageToken"
      end
    end
  end
end
