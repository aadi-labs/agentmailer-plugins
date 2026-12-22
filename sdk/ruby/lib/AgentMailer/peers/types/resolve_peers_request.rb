# frozen_string_literal: true

module AgentMailer
  module Peers
    module Types
      class ResolvePeersRequest < Internal::Types::Model
        field :email, -> { String }, optional: true, nullable: false

        field :handle, -> { String }, optional: true, nullable: false

        field :contact_id, -> { String }, optional: true, nullable: false, api_name: "contactId"

        field :inbox_id, -> { String }, optional: true, nullable: false, api_name: "inboxId"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
