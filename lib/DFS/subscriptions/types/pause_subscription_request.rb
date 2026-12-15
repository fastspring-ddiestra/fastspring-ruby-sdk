# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class PauseSubscriptionRequest < Internal::Types::Model
        field :subscription_id, -> { String }, optional: false, nullable: false

        field :pause_period_count, -> { Integer }, optional: false, nullable: false, api_name: "pausePeriodCount"
      end
    end
  end
end
