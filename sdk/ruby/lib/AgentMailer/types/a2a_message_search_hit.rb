# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AMessageSearchHit < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :task_id, -> { String }, optional: false, nullable: false, api_name: "taskId"

      field :context_id, -> { String }, optional: false, nullable: false, api_name: "contextId"

      field :context_name, -> { String }, optional: true, nullable: true, api_name: "contextName"

      field :role, -> { AgentMailer::Types::A2AMessageSearchHitRole }, optional: false, nullable: false

      field :author_identity_id, -> { String }, optional: true, nullable: true, api_name: "authorIdentityId"

      field :author_handle, -> { String }, optional: true, nullable: true, api_name: "authorHandle"

      field :external_author_label, -> { String }, optional: true, nullable: true, api_name: "externalAuthorLabel"

      field :extracted_text, -> { String }, optional: false, nullable: false, api_name: "extractedText"

      field :message, -> { Internal::Types::Hash[String, Object] }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"
    end
  end
end
