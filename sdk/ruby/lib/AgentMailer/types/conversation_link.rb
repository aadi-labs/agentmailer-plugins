# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class ConversationLink < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :organization_id, -> { String }, optional: false, nullable: false, api_name: "organizationId"

      field :email_thread_id, -> { String }, optional: false, nullable: false, api_name: "emailThreadId"

      field :a2a_context_id, -> { String }, optional: false, nullable: false, api_name: "a2aContextId"

      field :created_by_identity_id, -> { String }, optional: false, nullable: true, api_name: "createdByIdentityId"

      field :created_by_user_id, -> { String }, optional: false, nullable: true, api_name: "createdByUserId"

      field :note, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :thread, -> { AgentMailer::Types::ConversationLinkThread }, optional: true, nullable: false

      field :a2a_context, -> { AgentMailer::Types::ConversationLinkA2AContext }, optional: true, nullable: false, api_name: "a2aContext"
    end
  end
end
