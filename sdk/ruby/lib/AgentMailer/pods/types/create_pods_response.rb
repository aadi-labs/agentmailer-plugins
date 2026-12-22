# frozen_string_literal: true

require_relative "../../../AgentMailer"

module AgentMailer
  module Pods
    module Types
      class CreatePodsResponse < Internal::Types::Model
        field :pod, -> { AgentMailer::Types::Pod }, optional: false, nullable: false
      end
    end
  end
end
