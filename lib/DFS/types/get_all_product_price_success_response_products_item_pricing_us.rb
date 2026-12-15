# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing details for the US region.
    class GetAllProductPriceSuccessResponseProductsItemPricingUs < Internal::Types::Model
      field :currency, -> { String }, optional: true, nullable: false

      field :price, -> { Float }, optional: true, nullable: false

      field :display, -> { String }, optional: true, nullable: false

      field :quantity_discount, -> { Internal::Types::Hash[String, DFS::Types::DiscountAppliedToProduct] }, optional: true, nullable: false, api_name: "quantityDiscount"

      field :discount_reason, -> { DFS::Types::GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountReason }, optional: true, nullable: false, api_name: "discountReason"

      field :discount_period_count, -> { DFS::Types::GetAllProductPriceSuccessResponseProductsItemPricingUsDiscountPeriodCount }, optional: true, nullable: false, api_name: "discountPeriodCount"

      field :available, -> { DFS::Types::GetAllProductPriceSuccessResponseProductsItemPricingUsAvailable }, optional: true, nullable: false

      field :setup_fee_price, -> { Float }, optional: true, nullable: false, api_name: "setupFeePrice"

      field :setup_fee_price_display, -> { String }, optional: true, nullable: false, api_name: "setupFeePriceDisplay"

      field :setup_fee_reason, -> { DFS::Types::GetAllProductPriceSuccessResponseProductsItemPricingUsSetupFeeReason }, optional: true, nullable: false, api_name: "setupFeeReason"
    end
  end
end
