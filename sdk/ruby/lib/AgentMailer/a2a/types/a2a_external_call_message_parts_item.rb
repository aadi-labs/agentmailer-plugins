# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module A2A
    module Types
      class A2AExternalCallMessagePartsItem < Internal::Types::Model
        field :text, -> { String }, optional: true, nullable: false

        field :raw, -> { String }, optional: true, nullable: false

        field :url, -> { String }, optional: true, nullable: false

        field :data, -> { AgentMailer::Types::A2AExternalCallSchema0 }, optional: true, nullable: true

        field :metadata, -> { Internal::Types::Hash[String, AgentMailer::Types::A2AExternalCallSchema0] }, optional: true, nullable: false

        field :filename, -> { String }, optional: true, nullable: false

        field :media_type, -> { String }, optional: true, nullable: false, api_name: "mediaType"
      end
    end
  end
end
