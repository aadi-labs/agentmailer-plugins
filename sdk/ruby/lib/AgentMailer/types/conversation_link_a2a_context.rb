# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class ConversationLinkA2AContext < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: true

      field :participant_a_handle, -> { String }, optional: false, nullable: false, api_name: "participantAHandle"

      field :participant_b_handle, -> { String }, optional: false, nullable: true, api_name: "participantBHandle"

      field :external_peer_name, -> { String }, optional: false, nullable: true, api_name: "externalPeerName"

      field :active_task_count, -> { Integer }, optional: false, nullable: false, api_name: "activeTaskCount"

      field :last_activity_at, -> { String }, optional: false, nullable: false, api_name: "lastActivityAt"
    end
  end
end
