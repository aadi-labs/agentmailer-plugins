# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module DeliverabilitySummaryScope
      extend AgentMailer::Internal::Types::Enum

      ORGANIZATION = "organization"
      POD = "pod"
      INBOX = "inbox"
    end
  end
end
