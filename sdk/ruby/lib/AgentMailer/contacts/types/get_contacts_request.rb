# frozen_string_literal: true

module AgentMailer
  module Contacts
    module Types
      class GetContactsRequest < Internal::Types::Model
        field :contact_id, -> { String }, optional: false, nullable: false, api_name: "contactId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
