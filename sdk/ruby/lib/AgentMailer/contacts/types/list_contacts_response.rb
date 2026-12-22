# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Contacts
    module Types
      class ListContactsResponse < Internal::Types::Model
        field :contacts, -> { Internal::Types::Array[AgentMailer::Types::Contact] }, optional: false, nullable: false

        field :next_page_token, -> { String }, optional: true, nullable: false, api_name: "nextPageToken"
      end
    end
  end
end
