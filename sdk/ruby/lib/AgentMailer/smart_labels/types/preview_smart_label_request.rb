# frozen_string_literal: true

module AgentMailer
  module SmartLabels
    module Types
      class PreviewSmartLabelRequest < Internal::Types::Model
        field :prompt, -> { String }, optional: false, nullable: false

        field :min_confidence, -> { Float }, optional: true, nullable: false, api_name: "minConfidence"

        field :pod_id, -> { String }, optional: true, nullable: false, api_name: "podId"

        field :inbox_id, -> { String }, optional: true, nullable: true, api_name: "inboxId"

        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
