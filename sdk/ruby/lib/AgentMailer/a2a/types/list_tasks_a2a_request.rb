# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class ListTasksA2ARequest < Internal::Types::Model
        field :direction, -> { AgentMailer::A2A::Types::ListTasksA2ARequestDirection }, optional: true, nullable: false

        field :state, -> { AgentMailer::A2A::Types::ListTasksA2ARequestState }, optional: true, nullable: false

        field :context_id, -> { String }, optional: true, nullable: false, api_name: "contextId"

        field :peer_handle, -> { String }, optional: true, nullable: false, api_name: "peerHandle"

        field :history_length, -> { Integer }, optional: true, nullable: false, api_name: "historyLength"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page_token, -> { String }, optional: true, nullable: false, api_name: "pageToken"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
