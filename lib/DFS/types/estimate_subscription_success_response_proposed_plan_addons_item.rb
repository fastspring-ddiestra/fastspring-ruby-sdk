# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class EstimateSubscriptionSuccessResponseProposedPlanAddonsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :pricing, -> { DFS::Types::EstimateSubscriptionSuccessResponseProposedPlanAddonsItemPricing }, optional: true, nullable: false
    end
  end
end
