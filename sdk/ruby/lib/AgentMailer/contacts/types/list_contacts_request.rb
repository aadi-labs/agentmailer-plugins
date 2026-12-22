# frozen_string_literal: true

module AgentMailer
  module Contacts
    module Types
      class ListContactsRequest < Internal::Types::Model
        field :q, -> { String }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page_token, -> { String }, optional: true, nullable: false, api_name: "pageToken"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
