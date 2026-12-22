# frozen_string_literal: true

module AgentMailer
  module A2A
    module Types
      class SearchDirectoryA2ARequest < Internal::Types::Model
        field :scope, -> { AgentMailer::A2A::Types::SearchDirectoryA2ARequestScope }, optional: true, nullable: false

        field :q, -> { String }, optional: true, nullable: false

        field :verified_domain, -> { String }, optional: true, nullable: false, api_name: "verifiedDomain"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page_token, -> { String }, optional: true, nullable: false, api_name: "pageToken"
      end
    end
  end
end
