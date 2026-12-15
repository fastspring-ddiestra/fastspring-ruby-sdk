# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # Pricing details for the product.
      class CreateoneormorenewproductsRequestProductsItemPricing < Internal::Types::Model
        field :price, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingPrice }, optional: false, nullable: false

        field :trial, -> { Integer }, optional: true, nullable: false

        field :interval, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingInterval }, optional: true, nullable: false

        field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

        field :quantity_behavior, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingQuantityBehavior }, optional: true, nullable: false, api_name: "quantityBehavior"

        field :quantity_default, -> { Integer }, optional: true, nullable: false, api_name: "quantityDefault"

        field :payment_collected, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "paymentCollected"

        field :paid_trial, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "paidTrial"

        field :trial_price, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingTrialPrice }, optional: true, nullable: false, api_name: "trialPrice"

        field :quantity_discounts, -> { Internal::Types::Hash[String, DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue] }, optional: true, nullable: false, api_name: "quantityDiscounts"

        field :discount_reason, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingDiscountReason }, optional: true, nullable: false, api_name: "discountReason"

        field :discount_duration, -> { Integer }, optional: true, nullable: false, api_name: "discountDuration"

        field :reminder_notification, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingReminderNotification }, optional: true, nullable: false, api_name: "reminderNotification"

        field :overdue_notification, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingOverdueNotification }, optional: true, nullable: false, api_name: "overdueNotification"

        field :cancellation, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingCancellation }, optional: true, nullable: false
      end
    end
  end
end
