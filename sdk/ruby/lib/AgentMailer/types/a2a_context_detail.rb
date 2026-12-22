# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AContextDetail < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :tasks, -> { Internal::Types::Array[Internal::Types::Hash[String, Object]] }, optional: false, nullable: false
    end
  end
end
