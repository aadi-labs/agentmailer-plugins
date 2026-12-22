# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Drafts
    module Types
      class DraftCreateBccItem < Internal::Types::Model
        extend AgentMailer::Internal::Types::Union

        member -> { String }

        member -> { AgentMailer::Drafts::Types::DraftCreateBccItemAddress }
      end
    end
  end
end
