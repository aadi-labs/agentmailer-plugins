# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class A2AExternalCall < Internal::Types::Model
        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :target_card_url, -> { String }, optional: false, nullable: false, api_name: "targetCardUrl"

        field :message, -> { AgentMailer::A2A::Types::A2AExternalCallMessage }, optional: false, nullable: false

        field :context_id, -> { String }, optional: true, nullable: false, api_name: "contextId"

        field :metadata, -> { Internal::Types::Hash[String, AgentMailer::Types::A2AExternalCallSchema0] }, optional: true, nullable: false

        field :remote_authorization, -> { String }, optional: true, nullable: false, api_name: "remoteAuthorization"
      end
    end
  end
end
