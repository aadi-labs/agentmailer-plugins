# frozen_string_literal: true

module AgentMailer
  module ConversationLinks
    module Types
      class ListConversationLinksRequest < Internal::Types::Model
        field :thread_id, -> { String }, optional: true, nullable: false, api_name: "threadId"

        field :context_id, -> { String }, optional: true, nullable: false, api_name: "contextId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
