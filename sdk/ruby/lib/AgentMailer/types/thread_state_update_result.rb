# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class ThreadStateUpdateResult < Internal::Types::Model
      field :thread, -> { AgentMailer::Types::ThreadStateUpdateResultThread }, optional: false, nullable: false

      field :updated_count, -> { Integer }, optional: false, nullable: false, api_name: "updatedCount"
    end
  end
end
