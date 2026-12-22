# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class ListContextsA2ARequest < Internal::Types::Model
        field :direction, -> { AgentMailer::A2A::Types::ListContextsA2ARequestDirection }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page_token, -> { String }, optional: true, nullable: false, api_name: "pageToken"

        field :agent_mailer_identity, -> { String }, optional: true, nullable: false, api_name: "AgentMailer-Identity"
      end
    end
  end
end
