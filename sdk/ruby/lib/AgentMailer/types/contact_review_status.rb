# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module ContactReviewStatus
      extend AgentMailer::Internal::Types::Enum

      UNREVIEWED = "unreviewed"
      CONFIRMED = "confirmed"
      DISMISSED = "dismissed"
    end
  end
end
