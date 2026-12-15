# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Full coupon details.
    class CouponResponse < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :discount, -> { DFS::Types::DiscountResponseConfig }, optional: true, nullable: false

      field :discount_period_count, -> { Integer }, optional: true, nullable: true, api_name: "discountPeriodCount"

      field :apply_discount_immediately, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "applyDiscountImmediately"

      field :combine, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :order_level_discount, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "orderLevelDiscount"

      field :reason, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false

      field :limit, -> { String }, optional: true, nullable: false

      field :available, -> { DFS::Types::CouponResponseAvailable }, optional: true, nullable: false

      field :codes, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :products, -> { Internal::Types::Array[Object] }, optional: true, nullable: false
    end
  end
end
