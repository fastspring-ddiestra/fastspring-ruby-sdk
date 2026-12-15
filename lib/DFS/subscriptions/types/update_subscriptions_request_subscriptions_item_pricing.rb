# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      # Pricing and discount details for the subscription.
      class UpdateSubscriptionsRequestSubscriptionsItemPricing < Internal::Types::Model
        field :price, -> { DFS::Subscriptions::Types::UpdateSubscriptionsRequestSubscriptionsItemPricingPrice }, optional: true, nullable: false

        field :discount, -> { DFS::Types::DiscountSubscription }, optional: true, nullable: false
      end
    end
  end
end
