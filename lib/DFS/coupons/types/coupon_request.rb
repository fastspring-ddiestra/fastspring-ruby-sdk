# frozen_string_literal: true

module DFS
  module Coupons
    module Types
      class CouponRequest < Internal::Types::Model
        field :coupon, -> { String }, optional: false, nullable: false

        field :order_level_discount, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "orderLevelDiscount"

        field :has_multi_discount, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "hasMultiDiscount"

        field :discount, -> { DFS::Types::DiscountConfig }, optional: true, nullable: false

        field :discounts, -> { Internal::Types::Array[DFS::Types::MultiDiscountTier] }, optional: true, nullable: false

        field :discount_period_count, -> { Integer }, optional: true, nullable: false, api_name: "discountPeriodCount"

        field :apply_discount_immediately, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "applyDiscountImmediately"

        field :combine, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :auto_select_discount, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "autoSelectDiscount"

        field :reason, -> { DFS::Coupons::Types::CouponRequestReason }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false

        field :available, -> { DFS::Types::Availability }, optional: true, nullable: false

        field :codes, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :products, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      end
    end
  end
end
