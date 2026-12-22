# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class PeerResolutionContactChannelsItem < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :contact_id, -> { String }, optional: false, nullable: false, api_name: "contactId"

      field :kind, -> { AgentMailer::Types::PeerResolutionContactChannelsItemKind }, optional: false, nullable: false

      field :value, -> { String }, optional: false, nullable: false

      field :label, -> { String }, optional: false, nullable: true

      field :is_primary, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "isPrimary"

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
