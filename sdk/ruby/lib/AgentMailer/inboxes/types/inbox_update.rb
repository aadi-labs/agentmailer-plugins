# frozen_string_literal: true

module AgentMailer
  module Inboxes
    module Types
      class InboxUpdate < Internal::Types::Model
        field :inbox_id, -> { String }, optional: false, nullable: false, api_name: "inboxId"

        field :display_name, -> { String }, optional: true, nullable: true, api_name: "displayName"

        field :client_id, -> { String }, optional: true, nullable: true, api_name: "clientId"

        field :metadata, -> { Internal::Types::Hash[String, AgentMailer::Inboxes::Types::InboxUpdateMetadataValue] }, optional: true, nullable: true

        field :signature_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "signatureEnabled"

        field :signature_text, -> { String }, optional: true, nullable: true, api_name: "signatureText"

        field :signature_html, -> { String }, optional: true, nullable: true, api_name: "signatureHtml"
      end
    end
  end
end
