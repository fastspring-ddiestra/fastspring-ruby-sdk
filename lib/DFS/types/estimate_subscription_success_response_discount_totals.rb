# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Discount amounts broken down by type.
    class EstimateSubscriptionSuccessResponseDiscountTotals < Internal::Types::Model
      field :product_level_discount_total, -> { Float }, optional: true, nullable: false, api_name: "productLevelDiscountTotal"

      field :product_level_discount_total_display, -> { String }, optional: true, nullable: false, api_name: "productLevelDiscountTotalDisplay"

      field :coupon_level_discount_total, -> { Float }, optional: true, nullable: false, api_name: "couponLevelDiscountTotal"

      field :coupon_level_discount_total_display, -> { String }, optional: true, nullable: false, api_name: "couponLevelDiscountTotalDisplay"
    end
  end
end
