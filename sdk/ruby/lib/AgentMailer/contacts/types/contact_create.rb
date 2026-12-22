# frozen_string_literal: true

module AgentMailer
  module Contacts
    module Types
      class ContactCreate < Internal::Types::Model
        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :given_name, -> { String }, optional: true, nullable: true, api_name: "givenName"

        field :family_name, -> { String }, optional: true, nullable: true, api_name: "familyName"

        field :company_name, -> { String }, optional: true, nullable: true, api_name: "companyName"

        field :preferred_name, -> { String }, optional: true, nullable: true, api_name: "preferredName"

        field :notes, -> { String }, optional: true, nullable: true

        field :channels, -> { Internal::Types::Array[AgentMailer::Contacts::Types::ContactCreateChannelsItem] }, optional: true, nullable: false
      end
    end
  end
end
