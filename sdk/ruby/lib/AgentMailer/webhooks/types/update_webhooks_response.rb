# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Webhooks
    module Types
      class UpdateWebhooksResponse < Internal::Types::Model
        field :webhook, -> { AgentMailer::Types::Webhook }, optional: false, nullable: false
      end
    end
  end
end
