# frozen_string_literal: true

module AgentMailer
  module SmartLabels
    module Types
      class UpdateSmartLabelRequest < Internal::Types::Model
        field :smart_label_id, -> { String }, optional: false, nullable: false, api_name: "smartLabelId"

        field :inbox_id, -> { String }, optional: true, nullable: true, api_name: "inboxId"

        field :name, -> { String }, optional: true, nullable: false

        field :label_name, -> { String }, optional: true, nullable: false, api_name: "labelName"

        field :color, -> { String }, optional: true, nullable: true

        field :prompt, -> { String }, optional: true, nullable: false

        field :min_confidence, -> { Float }, optional: true, nullable: false, api_name: "minConfidence"

        field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
