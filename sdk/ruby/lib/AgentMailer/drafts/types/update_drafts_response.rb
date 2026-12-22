# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Drafts
    module Types
      class UpdateDraftsResponse < Internal::Types::Model
        field :draft, -> { AgentMailer::Types::Draft }, optional: false, nullable: false
      end
    end
  end
end
