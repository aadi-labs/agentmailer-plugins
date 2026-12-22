# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Contacts
    module Types
      class ContactCreateChannelsItem < Internal::Types::Model
        field :kind, -> { AgentMailer::Contacts::Types::ContactCreateChannelsItemKind }, optional: false, nullable: false

        field :value, -> { String }, optional: false, nullable: false

        field :label, -> { String }, optional: true, nullable: true

        field :is_primary, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isPrimary"
      end
    end
  end
end
