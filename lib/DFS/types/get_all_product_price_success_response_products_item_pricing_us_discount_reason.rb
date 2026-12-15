# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Reason for the discount, keyed by language code (for example `{"en": "Seasonal Promotion"}`). When the product has
    # no discount, the API returns the literal string `"null"` instead of an object.
    class GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason < Internal::Types::Model
      extend DFS::Internal::Types::Union

      member -> { Internal::Types::Hash[String, String] }

      member -> { String }
    end
  end
end
