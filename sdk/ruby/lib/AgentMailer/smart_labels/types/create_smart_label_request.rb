# frozen_string_literal: true

module AgentMailer
  module SmartLabels
    module Types
      class CreateSmartLabelRequest < Internal::Types::Model
        field :pod_id, -> { String }, optional: true, nullable: false, api_name: "podId"

        field :inbox_id, -> { String }, optional: true, nullable: true, api_name: "inboxId"

        field :name, -> { String }, optional: false, nullable: false

        field :label_name, -> { String }, optional: false, nullable: false, api_name: "labelName"

        field :color, -> { String }, optional: true, nullable: true

        field :prompt, -> { String }, optional: false, nullable: false

        field :min_confidence, -> { Float }, optional: true, nullable: false, api_name: "minConfidence"

        field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
