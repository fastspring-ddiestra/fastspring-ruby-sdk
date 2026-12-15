# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing details for the product.
    class GetProductsByPthProductsItemPricing < Internal::Types::Model
      field :trial, -> { Integer }, optional: true, nullable: false

      field :interval, -> { DFS::Types::GetProductsByPthProductsItemPricingInterval }, optional: true, nullable: false

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

      field :interval_count, -> { Integer }, optional: true, nullable: false, api_name: "intervalCount"

      field :quantity_behavior, -> { DFS::Types::GetProductsByPthProductsItemPricingQuantityBehavior }, optional: true, nullable: false, api_name: "quantityBehavior"

      field :quantity_default, -> { Integer }, optional: true, nullable: false, api_name: "quantityDefault"

      field :price, -> { DFS::Types::GetProductsByPthProductsItemPricingPrice }, optional: true, nullable: false

      field :quantity_discounts, -> { Internal::Types::Hash[String, DFS::Types::GetProductsByPthProductsItemPricingQuantityDiscountsValue] }, optional: true, nullable: false, api_name: "quantityDiscounts"

      field :date_limits_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "dateLimitsEnabled"

      field :setup_fee, -> { DFS::Types::GetProductsByPthProductsItemPricingSetupFee }, optional: true, nullable: false, api_name: "setupFee"

      field :reminder_notification, -> { DFS::Types::GetProductsByPthProductsItemPricingReminderNotification }, optional: true, nullable: false, api_name: "reminderNotification"

      field :overdue_notification, -> { DFS::Types::GetProductsByPthProductsItemPricingOverdueNotification }, optional: true, nullable: false, api_name: "overdueNotification"

      field :cancellation, -> { DFS::Types::GetProductsByPthProductsItemPricingCancellation }, optional: true, nullable: false
    end
  end
end
