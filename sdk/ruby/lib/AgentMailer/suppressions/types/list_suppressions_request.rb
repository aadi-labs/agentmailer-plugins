# frozen_string_literal: true

module AgentMailer
  module Suppressions
    module Types
      class ListSuppressionsRequest < Internal::Types::Model
        field :reason, -> { AgentMailer::Suppressions::Types::ListSuppressionsRequestReason }, optional: true, nullable: false

        field :query, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false

        field :cursor, -> { String }, optional: true, nullable: false
      end
    end
  end
end
