# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Messages
    module Types
      class ReplyAllMessagesResponse < Internal::Types::Model
        field :message, -> { AgentMailer::Types::Message }, optional: false, nullable: false
      end
    end
  end
end
