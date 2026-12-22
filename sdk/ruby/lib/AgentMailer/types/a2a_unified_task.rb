# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AUnifiedTask < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :context_id, -> { String }, optional: false, nullable: false, api_name: "contextId"

      field :context_name, -> { String }, optional: true, nullable: true, api_name: "contextName"

      field :direction, -> { AgentMailer::Types::A2AUnifiedTaskDirection }, optional: false, nullable: false

      field :requester_identity_id, -> { String }, optional: false, nullable: false, api_name: "requesterIdentityId"

      field :requester_handle, -> { String }, optional: false, nullable: false, api_name: "requesterHandle"

      field :worker_identity_id, -> { String }, optional: true, nullable: true, api_name: "workerIdentityId"

      field :worker_handle, -> { String }, optional: true, nullable: true, api_name: "workerHandle"

      field :external_target_url, -> { String }, optional: true, nullable: true, api_name: "externalTargetUrl"

      field :external_agent_name, -> { String }, optional: true, nullable: true, api_name: "externalAgentName"

      field :external_task_id, -> { String }, optional: true, nullable: true, api_name: "externalTaskId"

      field :external_context_id, -> { String }, optional: true, nullable: true, api_name: "externalContextId"

      field :state, -> { String }, optional: false, nullable: false

      field :status_updated_at, -> { String }, optional: false, nullable: false, api_name: "statusUpdatedAt"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"

      field :safety_flagged, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "safetyFlagged"
    end
  end
end
