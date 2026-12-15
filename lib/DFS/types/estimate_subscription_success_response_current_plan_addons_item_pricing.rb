# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing details of the add-on.
    class EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricing < Internal::Types::Model
      field :price, -> { DFS::Types::EstimateSubscriptionSuccessResponseCurrentPlanAddonsItemPricingPrice }, optional: true, nullable: false
    end
  end
end
