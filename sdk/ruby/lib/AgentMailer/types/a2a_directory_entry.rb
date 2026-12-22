# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class A2ADirectoryEntry < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :handle, -> { String }, optional: false, nullable: false

      field :name, -> { String }, optional: false, nullable: false

      field :description, -> { String }, optional: false, nullable: false

      field :skills, -> { Internal::Types::Array[Internal::Types::Hash[String, Object]] }, optional: false, nullable: false

      field :publicly_discoverable, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "publiclyDiscoverable"

      field :inbound_filter_mode, -> { AgentMailer::Types::A2ADirectoryEntryInboundFilterMode }, optional: false, nullable: false, api_name: "inboundFilterMode"

      field :verified_domain, -> { AgentMailer::Types::A2ADirectoryEntryVerifiedDomain }, optional: true, nullable: true, api_name: "verifiedDomain"

      field :card_url, -> { String }, optional: false, nullable: false, api_name: "cardUrl"

      field :rpc_url, -> { String }, optional: false, nullable: false, api_name: "rpcUrl"
    end
  end
end
