# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module ConversationLinks
    module Types
      class CreateConversationLinksResponse < Internal::Types::Model
        field :link, -> { AgentMailer::Types::ConversationLink }, optional: false, nullable: false
      end
    end
  end
end
