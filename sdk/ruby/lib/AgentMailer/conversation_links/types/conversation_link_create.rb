# frozen_string_literal: true

module AgentMailer
  module ConversationLinks
    module Types
      class ConversationLinkCreate < Internal::Types::Model
        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :email_thread_id, -> { String }, optional: false, nullable: false, api_name: "emailThreadId"

        field :a2a_context_id, -> { String }, optional: false, nullable: false, api_name: "a2aContextId"

        field :note, -> { String }, optional: true, nullable: false
      end
    end
  end
end
