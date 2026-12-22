# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class SearchMessagesA2ARequest < Internal::Types::Model
        field :q, -> { String }, optional: true, nullable: false

        field :context_id, -> { String }, optional: true, nullable: false, api_name: "contextId"

        field :task_id, -> { String }, optional: true, nullable: false, api_name: "taskId"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page_token, -> { String }, optional: true, nullable: false, api_name: "pageToken"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
