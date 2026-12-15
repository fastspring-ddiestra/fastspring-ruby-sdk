# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      # Pricing details for the add-on.
      class UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricing < Internal::Types::Model
        field :price, -> { DFS::Subscriptions::Types::UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricingPrice }, optional: true, nullable: false
      end
    end
  end
end
