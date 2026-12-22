# frozen_string_literal: true

module AgentMailer
  module Contacts
    module Types
      class LookupContactsRequest < Internal::Types::Model
        field :email, -> { String }, optional: true, nullable: false

        field :email_contains, -> { String }, optional: true, nullable: false, api_name: "emailContains"

        field :email_domain, -> { String }, optional: true, nullable: false, api_name: "emailDomain"

        field :a2a_handle, -> { String }, optional: true, nullable: false, api_name: "a2aHandle"

        field :a2a_card_url, -> { String }, optional: true, nullable: false, api_name: "a2aCardUrl"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
