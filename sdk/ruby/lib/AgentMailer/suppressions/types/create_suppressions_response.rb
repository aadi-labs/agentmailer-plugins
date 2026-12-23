# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Suppressions
    module Types
      class CreateSuppressionsResponse < Internal::Types::Model
        field :suppression, -> { AgentMailer::Types::Suppression }, optional: false, nullable: false
      end
    end
  end
end
