# frozen_string_literal: true

module AgentMailer
  module SmartLabels
    module Types
      class ListSmartLabelsRequest < Internal::Types::Model
        field :pod_id, -> { String }, optional: true, nullable: false, api_name: "podId"

        field :inbox_id, -> { String }, optional: true, nullable: false, api_name: "inboxId"

        field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
