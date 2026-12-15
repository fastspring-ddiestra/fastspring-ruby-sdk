# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Cancellation details for the product pricing.
    class GetProductsByPthProductsItemPricingCancellation < Internal::Types::Model
      field :interval, -> { DFS::Types::GetProductsByPthProductsItemPricingCancellationInterval }, optional: true, nullable: false

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"
    end
  end
end
