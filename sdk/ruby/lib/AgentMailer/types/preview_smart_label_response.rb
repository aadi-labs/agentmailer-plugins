# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class PreviewSmartLabelResponse < Internal::Types::Model
      field :model, -> { String }, optional: false, nullable: false

      field :min_confidence, -> { Float }, optional: false, nullable: false, api_name: "minConfidence"

      field :evaluated_count, -> { Integer }, optional: false, nullable: false, api_name: "evaluatedCount"

      field :matched_count, -> { Integer }, optional: false, nullable: false, api_name: "matchedCount"

      field :samples, -> { Internal::Types::Array[AgentMailer::Types::SmartLabelPreviewSample] }, optional: false, nullable: false
    end
  end
end
