# frozen_string_literal: true

module AgentMailer
  module Threads
    module Types
      class ThreadStateUpdate < Internal::Types::Model
        field :inbox_id, -> { String }, optional: false, nullable: false, api_name: "inboxId"

        field :thread_id, -> { String }, optional: false, nullable: false, api_name: "threadId"

        field :is_read, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isRead"

        field :is_starred, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isStarred"

        field :archived, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
