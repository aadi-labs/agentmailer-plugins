# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Lists
    module Types
      class RemoveEntryListsResponse < Internal::Types::Model
        field :list, -> { AgentMailer::Types::List }, optional: false, nullable: false
      end
    end
  end
end
