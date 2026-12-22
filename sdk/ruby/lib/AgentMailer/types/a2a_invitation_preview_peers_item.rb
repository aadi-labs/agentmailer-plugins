# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AInvitationPreviewPeersItem < Internal::Types::Model
      field :handle, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: false, nullable: false

      field :verified_domain, -> { AgentMailer::Types::A2AInvitationPreviewPeersItemVerifiedDomain }, optional: false, nullable: true, api_name: "verifiedDomain"
    end
  end
end
