# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Threads
    module Types
      module ListThreadsRequestDirection
        extend AgentMailer::Internal::Types::Enum

        INBOUND = "inbound"
        OUTBOUND = "outbound"
      end
    end
  end
end
