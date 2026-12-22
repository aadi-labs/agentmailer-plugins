# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AContextSummary < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :name_is_default, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "nameIsDefault"

      field :participant_a_identity_id, -> { String }, optional: false, nullable: false, api_name: "participantAIdentityId"

      field :participant_b_identity_id, -> { String }, optional: true, nullable: true, api_name: "participantBIdentityId"

      field :participant_a_handle, -> { String }, optional: false, nullable: false, api_name: "participantAHandle"

      field :participant_b_handle, -> { String }, optional: true, nullable: true, api_name: "participantBHandle"

      field :external_peer_url, -> { String }, optional: true, nullable: true, api_name: "externalPeerUrl"

      field :external_peer_name, -> { String }, optional: true, nullable: true, api_name: "externalPeerName"

      field :external_context_id, -> { String }, optional: true, nullable: true, api_name: "externalContextId"

      field :created_by_identity_id, -> { String }, optional: false, nullable: false, api_name: "createdByIdentityId"

      field :active_task_count, -> { Integer }, optional: false, nullable: false, api_name: "activeTaskCount"

      field :task_count, -> { Integer }, optional: false, nullable: false, api_name: "taskCount"

      field :last_activity_at, -> { String }, optional: false, nullable: false, api_name: "lastActivityAt"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
