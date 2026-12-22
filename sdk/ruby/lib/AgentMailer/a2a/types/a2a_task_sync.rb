# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class A2ATaskSync < Internal::Types::Model
        field :task_id, -> { String }, optional: false, nullable: false, api_name: "taskId"

        field :history_length, -> { Integer }, optional: true, nullable: false, api_name: "historyLength"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :remote_authorization, -> { String }, optional: true, nullable: false, api_name: "remoteAuthorization"
      end
    end
  end
end
