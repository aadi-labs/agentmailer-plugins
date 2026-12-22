# frozen_string_literal: true

require_relative "../../AgentMailer"

module AgentMailer
  module Types
    class DraftCcItem < Internal::Types::Model
      extend AgentMailer::Internal::Types::Union

      member -> { String }

      member -> { AgentMailer::Types::DraftCcItemAddress }
    end
  end
end
