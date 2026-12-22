# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Contacts
    module Types
      module ContactAgentUpdateAddChannelsItemKind
        extend AgentMailer::Internal::Types::Enum

        EMAIL = "email"
        A2A_HANDLE = "a2a_handle"
        A2A_CARD_URL = "a2a_card_url"
      end
    end
  end
end
