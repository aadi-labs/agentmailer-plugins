# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module ConversationLinks
    module Types
      class ListConversationLinksResponse < Internal::Types::Model
        field :links, -> { Internal::Types::Array[AgentMailer::Types::ConversationLink] }, optional: false, nullable: false
      end
    end
  end
end
