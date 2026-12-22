# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class Contact < Internal::Types::Model
      field :id, -> { String }, optional: false, nullable: false

      field :organization_id, -> { String }, optional: false, nullable: false, api_name: "organizationId"

      field :given_name, -> { String }, optional: false, nullable: true, api_name: "givenName"

      field :family_name, -> { String }, optional: false, nullable: true, api_name: "familyName"

      field :company_name, -> { String }, optional: false, nullable: true, api_name: "companyName"

      field :preferred_name, -> { String }, optional: false, nullable: true, api_name: "preferredName"

      field :notes, -> { String }, optional: false, nullable: true

      field :review_status, -> { AgentMailer::Types::ContactReviewStatus }, optional: false, nullable: false, api_name: "reviewStatus"

      field :source, -> { AgentMailer::Types::ContactSource }, optional: false, nullable: false

      field :channels, -> { Internal::Types::Array[AgentMailer::Types::ContactChannelsItem] }, optional: false, nullable: false

      field :created_at, -> { String }, optional: false, nullable: false, api_name: "createdAt"

      field :updated_at, -> { String }, optional: false, nullable: false, api_name: "updatedAt"
    end
  end
end
