# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class CreatePushConfigA2AResponse < Internal::Types::Model
        field :push_config, -> { AgentMailer::Types::A2APushConfig }, optional: false, nullable: false, api_name: "pushConfig"
      end
    end
  end
end
