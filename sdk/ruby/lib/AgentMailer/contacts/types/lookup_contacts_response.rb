# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Contacts
    module Types
      class LookupContactsResponse < Internal::Types::Model
        field :contacts, -> { Internal::Types::Array[AgentMailer::Types::Contact] }, optional: false, nullable: false
      end
    end
  end
end
