# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      # Pricing details for the subscription.
      class EstimateSubscriptionsRequestPricing < Internal::Types::Model
        field :price, -> { DFS::Subscriptions::Types::EstimateSubscriptionsRequestPricingPrice }, optional: true, nullable: false
      end
    end
  end
end
