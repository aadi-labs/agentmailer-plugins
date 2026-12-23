# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module SmartLabels
    module Types
      class CreateSmartLabelsResponse < Internal::Types::Model
        field :smart_label, -> { AgentMailer::Types::SmartLabel }, optional: false, nullable: false, api_name: "smartLabel"
      end
    end
  end
end
