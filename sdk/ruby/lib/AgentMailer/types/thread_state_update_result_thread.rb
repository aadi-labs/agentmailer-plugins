# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class ThreadStateUpdateResultThread < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :subject, -> { String }, optional: false, nullable: false

      field :participants, -> { Internal::Types::Array[AgentMailer::Types::ThreadStateUpdateResultThreadParticipantsItem] }, optional: false, nullable: false

      field :message_count, -> { Integer }, optional: false, nullable: false, api_name: "messageCount"

      field :unread_count, -> { Integer }, optional: true, nullable: false, api_name: "unreadCount"

      field :is_starred, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isStarred"

      field :is_archived, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isArchived"

      field :linked_a2a_contexts, -> { Internal::Types::Array[AgentMailer::Types::ThreadStateUpdateResultThreadLinkedA2AContextsItem] }, optional: true, nullable: false, api_name: "linkedA2AContexts"

      field :last_message_at, -> { String }, optional: false, nullable: false, api_name: "lastMessageAt"
    end
  end
end
