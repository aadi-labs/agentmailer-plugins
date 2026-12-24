# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class ListPushConfigsA2ARequest < Internal::Types::Model
        field :task_id, -> { String }, optional: false, nullable: false, api_name: "taskId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
