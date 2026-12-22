# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class ConversationLinkThread < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :inbox_id, -> { String }, optional: false, nullable: false, api_name: "inboxId"

      field :subject, -> { String }, optional: false, nullable: false

      field :message_count, -> { Integer }, optional: false, nullable: false, api_name: "messageCount"

      field :last_message_at, -> { String }, optional: false, nullable: false, api_name: "lastMessageAt"
    end
  end
end
