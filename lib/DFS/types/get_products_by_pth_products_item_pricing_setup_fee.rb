# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # One-time setup fee details.
    class GetProductsByPthProductsItemPricingSetupFee < Internal::Types::Model
      field :price, -> { DFS::Types::GetProductsByPthProductsItemPricingSetupFeePrice }, optional: true, nullable: false

      field :title, -> { DFS::Types::GetProductsByPthProductsItemPricingSetupFeeTitle }, optional: true, nullable: false
    end
  end
end
