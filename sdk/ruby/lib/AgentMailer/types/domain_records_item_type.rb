# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module DomainRecordsItemType
      extend AgentMailer::Internal::Types::Enum

      CNAME = "CNAME"
      MX = "MX"
      TXT = "TXT"
    end
  end
end
