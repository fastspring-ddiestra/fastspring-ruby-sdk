# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # The price for the product in different currencies.
    class GetProductsByPthProductsItemPricingPrice < Internal::Types::Model
      field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
    end
  end
end
