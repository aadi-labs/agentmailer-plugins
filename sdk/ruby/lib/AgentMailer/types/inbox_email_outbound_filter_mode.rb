# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    module InboxEmailOutboundFilterMode
      extend AgentMailer::Internal::Types::Enum

      WHITELIST = "whitelist"
      BLACKLIST = "blacklist"
    end
  end
end
