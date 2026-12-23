# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class SmartLabel < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :pod_id, -> { String }, optional: false, nullable: false, api_name: "podId"

      field :inbox_id, -> { String }, optional: false, nullable: true, api_name: "inboxId"

      field :name, -> { String }, optional: false, nullable: false

      field :label_name, -> { String }, optional: false, nullable: false, api_name: "labelName"

      field :color, -> { String }, optional: false, nullable: true

      field :prompt, -> { String }, optional: false, nullable: false

      field :min_confidence, -> { Float }, optional: false, nullable: false, api_name: "minConfidence"

      field :enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
