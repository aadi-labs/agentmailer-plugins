# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Contacts
    module Types
      class UpdateContactsResponse < Internal::Types::Model
        field :contact, -> { AgentMailer::Types::Contact }, optional: false, nullable: false
      end
    end
  end
end
