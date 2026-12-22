# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class SearchMessagesA2AResponse < Internal::Types::Model
        field :messages, -> { Internal::Types::Array[AgentMailer::Types::A2AMessageSearchHit] }, optional: false, nullable: false

        field :next_page_token, -> { String }, optional: false, nullable: false, api_name: "nextPageToken"
      end
    end
  end
end
