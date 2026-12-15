# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      # Price override or discount for the add-on.
      class EstimateSubscriptionsRequestAddonsItemPricing < Internal::Types::Model
        field :price, -> { DFS::Subscriptions::Types::EstimateSubscriptionsRequestAddonsItemPricingPrice }, optional: true, nullable: false

        field :discount, -> { DFS::Types::DiscountSubscription }, optional: true, nullable: false
      end
    end
  end
end
