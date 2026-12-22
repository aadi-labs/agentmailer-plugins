# frozen_string_literal: true

module AgentMailer
  module Messages
    module Types
      class MessageStateUpdate < Internal::Types::Model
        field :inbox_id, -> { String }, optional: false, nullable: false, api_name: "inboxId"

        field :message_id, -> { String }, optional: false, nullable: false, api_name: "messageId"

        field :is_read, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isRead"

        field :is_starred, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isStarred"

        field :archived, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
