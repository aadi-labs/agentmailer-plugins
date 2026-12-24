# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2APushConfig < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :task_id, -> { String }, optional: false, nullable: false, api_name: "taskId"

      field :url, -> { String }, optional: false, nullable: false

      field :has_token, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "hasToken"

      field :auth_schemes, -> { Internal::Types::Array[AgentMailer::Types::A2APushConfigAuthSchemesItem] }, optional: false, nullable: false, api_name: "authSchemes"

      field :enabled, -> { Internal::Types::Boolean }, optional: false, nullable: false

      field :consecutive_failures, -> { Integer }, optional: false, nullable: false, api_name: "consecutiveFailures"

      field :last_status_code, -> { Integer }, optional: false, nullable: true, api_name: "lastStatusCode"

      field :last_error, -> { String }, optional: false, nullable: true, api_name: "lastError"

      field :last_delivered_at, -> { String }, optional: false, nullable: true, api_name: "lastDeliveredAt"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
