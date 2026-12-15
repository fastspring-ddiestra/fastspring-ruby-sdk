# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Price of the add-on by currency.
    class EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricingPrice < Internal::Types::Model
      field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
    end
  end
end
