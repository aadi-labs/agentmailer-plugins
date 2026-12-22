# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class A2ATaskCancel < Internal::Types::Model
        field :task_id, -> { String }, optional: false, nullable: false, api_name: "taskId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :remote_authorization, -> { String }, optional: true, nullable: false, api_name: "remoteAuthorization"
      end
    end
  end
end
