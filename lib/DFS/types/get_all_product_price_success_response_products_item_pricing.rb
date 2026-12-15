# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing details for the product in different regions.
    class GetAllProductPriceSuccessResponseProductsItemPricing < Internal::Types::Model
      field :us, -> { DFS::Types::GetAllProductPriceSuccessResponseProductsItemPricingUs }, optional: true, nullable: false, api_name: "US"
    end
  end
end
