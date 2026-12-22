# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Inboxes
    module Types
      class InboxUpdateMetadataValue < Internal::Types::Model
        extend AgentMailer::Internal::Types::Union

        member -> { String }

        member -> { Float }

        member -> { Internal::Types::Boolean }
      end
    end
  end
end
