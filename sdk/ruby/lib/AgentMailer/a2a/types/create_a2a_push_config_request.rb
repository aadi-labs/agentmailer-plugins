# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class CreateA2APushConfigRequest < Internal::Types::Model
        field :task_id, -> { String }, optional: false, nullable: false, api_name: "taskId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :id, -> { String }, optional: true, nullable: false

        field :url, -> { String }, optional: false, nullable: false

        field :token, -> { String }, optional: true, nullable: false

        field :authentication, -> { AgentMailer::A2A::Types::CreateA2APushConfigRequestAuthentication }, optional: true, nullable: false
      end
    end
  end
end
