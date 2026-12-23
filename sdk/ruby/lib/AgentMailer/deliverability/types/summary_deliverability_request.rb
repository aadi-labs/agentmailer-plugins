# frozen_string_literal: true

module AgentMailer
  module Deliverability
    module Types
      class SummaryDeliverabilityRequest < Internal::Types::Model
        field :pod_id, -> { String }, optional: true, nullable: false, api_name: "podId"

        field :inbox_id, -> { String }, optional: true, nullable: false, api_name: "inboxId"

        field :range, -> { AgentMailer::Deliverability::Types::SummaryDeliverabilityRequestRange }, optional: true, nullable: false
      end
    end
  end
end
