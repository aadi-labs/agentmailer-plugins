# frozen_string_literal: true

module AgentMailer
  module Contacts
    module Types
      class ContactAgentUpdate < Internal::Types::Model
        field :contact_id, -> { String }, optional: false, nullable: false, api_name: "contactId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"

        field :given_name, -> { String }, optional: true, nullable: true, api_name: "givenName"

        field :family_name, -> { String }, optional: true, nullable: true, api_name: "familyName"

        field :company_name, -> { String }, optional: true, nullable: true, api_name: "companyName"

        field :preferred_name, -> { String }, optional: true, nullable: true, api_name: "preferredName"

        field :notes, -> { String }, optional: true, nullable: true

        field :add_channels, -> { Internal::Types::Array[AgentMailer::Contacts::Types::ContactAgentUpdateAddChannelsItem] }, optional: true, nullable: false, api_name: "addChannels"

        field :remove_channel_ids, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "removeChannelIds"
      end
    end
  end
end
