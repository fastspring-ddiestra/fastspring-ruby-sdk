# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # The number of periods the discount is valid for. When the product has no discount, the API returns the literal
    # string `"null"` instead of a number.
    class GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount < Internal::Types::Model
      extend DFS::Internal::Types::Union

      member -> { Integer }

      member -> { String }
    end
  end
end
