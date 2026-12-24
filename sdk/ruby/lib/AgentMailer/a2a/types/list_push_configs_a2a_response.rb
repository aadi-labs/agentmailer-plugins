# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class ListPushConfigsA2AResponse < Internal::Types::Model
        field :push_configs, -> { Internal::Types::Array[AgentMailer::Types::A2APushConfig] }, optional: false, nullable: false, api_name: "pushConfigs"
      end
    end
  end
end
