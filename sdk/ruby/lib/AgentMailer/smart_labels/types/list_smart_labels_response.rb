# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module SmartLabels
    module Types
      class ListSmartLabelsResponse < Internal::Types::Model
        field :smart_labels, -> { Internal::Types::Array[AgentMailer::Types::SmartLabel] }, optional: false, nullable: false, api_name: "smartLabels"
      end
    end
  end
end
