# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class ThreadStateUpdateResultThreadLinkedA2AContextsItem < Internal::Types::Model
      field :link_id, -> { String }, optional: false, nullable: false, api_name: "linkId"

      field :context_id, -> { String }, optional: false, nullable: false, api_name: "contextId"

      field :name, -> { String }, optional: false, nullable: true

      field :peer_handle, -> { String }, optional: false, nullable: true, api_name: "peerHandle"

      field :external_peer_name, -> { String }, optional: false, nullable: true, api_name: "externalPeerName"

      field :active_task_count, -> { Integer }, optional: false, nullable: false, api_name: "activeTaskCount"

      field :last_activity_at, -> { String }, optional: false, nullable: false, api_name: "lastActivityAt"

      field :note, -> { String }, optional: false, nullable: true

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"
    end
  end
end
