# frozen_string_literal: true

module AgentMailer
  module Suppressions
    module Types
      class CreateSuppressionRequest < Internal::Types::Model
        field :email, -> { String }, optional: false, nullable: false

        field :reason, -> { AgentMailer::Suppressions::Types::CreateSuppressionRequestReason }, optional: true, nullable: false

        field :note, -> { String }, optional: true, nullable: false
      end
    end
  end
end
