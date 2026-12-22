# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2AInvitationPreview < Internal::Types::Model
      field :status, -> { AgentMailer::Types::A2AInvitationPreviewStatus }, optional: false, nullable: false

      field :expires_at, -> { String }, optional: false, nullable: false, api_name: "expiresAt"

      field :bound_email_masked, -> { String }, optional: false, nullable: true, api_name: "boundEmailMasked"

      field :peers, -> { Internal::Types::Array[AgentMailer::Types::A2AInvitationPreviewPeersItem] }, optional: false, nullable: false
    end
  end
end
