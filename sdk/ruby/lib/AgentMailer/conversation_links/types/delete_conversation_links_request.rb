# frozen_string_literal: true

module AgentMailer
  module ConversationLinks
    module Types
      class DeleteConversationLinksRequest < Internal::Types::Model
        field :link_id, -> { String }, optional: false, nullable: false, api_name: "linkId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
