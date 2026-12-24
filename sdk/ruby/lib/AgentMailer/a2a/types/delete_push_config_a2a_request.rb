# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class DeletePushConfigA2ARequest < Internal::Types::Model
        field :task_id, -> { String }, optional: false, nullable: false, api_name: "taskId"

        field :config_id, -> { String }, optional: false, nullable: false, api_name: "configId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
