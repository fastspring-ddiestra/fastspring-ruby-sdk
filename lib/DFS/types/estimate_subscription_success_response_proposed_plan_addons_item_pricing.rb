# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing details of the add-on.
    class EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing < Internal::Types::Model
      field :price, -> { DFS::Types::EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice }, optional: true, nullable: false
    end
  end
end
