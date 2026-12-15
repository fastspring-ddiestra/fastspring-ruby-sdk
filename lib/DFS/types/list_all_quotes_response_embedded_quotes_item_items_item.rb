# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :attributes, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: true

      field :custom_price, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "customPrice"

      field :display, -> { String }, optional: true, nullable: false

      field :image, -> { String }, optional: true, nullable: true

      field :interval_count, -> { String }, optional: true, nullable: true, api_name: "intervalCount"

      field :period, -> { String }, optional: true, nullable: true

      field :period_days, -> { String }, optional: true, nullable: true, api_name: "periodDays"

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :renew_into_products, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem] }, optional: true, nullable: false, api_name: "renewIntoProducts"

      field :taxes, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem] }, optional: true, nullable: false

      field :trial_days, -> { Integer }, optional: true, nullable: true, api_name: "trialDays"

      field :subscription, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :unit_trial_price, -> { Float }, optional: true, nullable: false, api_name: "unitTrialPrice"

      field :trial_price_without_tax, -> { Float }, optional: true, nullable: true, api_name: "trialPriceWithoutTax"

      field :trial_extended_price, -> { Float }, optional: true, nullable: true, api_name: "trialExtendedPrice"

      field :trial_extended_price_without_tax, -> { Float }, optional: true, nullable: true, api_name: "trialExtendedPriceWithoutTax"

      field :trial_unit_tax, -> { Float }, optional: true, nullable: true, api_name: "trialUnitTax"

      field :trial_extended_tax, -> { Float }, optional: true, nullable: true, api_name: "trialExtendedTax"

      field :driver, -> { String }, optional: true, nullable: true

      field :type, -> { String }, optional: true, nullable: true

      field :unit_coupon_discount, -> { Float }, optional: true, nullable: false, api_name: "unitCouponDiscount"

      field :unit_coupon_discount_display, -> { String }, optional: true, nullable: false, api_name: "unitCouponDiscountDisplay"

      field :unit_coupon_discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "unitCouponDiscountInPayoutCurrency"

      field :unit_coupon_discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "unitCouponDiscountInPayoutCurrencyDisplay"

      field :unit_discount, -> { Float }, optional: true, nullable: false, api_name: "unitDiscount"

      field :unit_discount_without_tax, -> { Float }, optional: true, nullable: false, api_name: "unitDiscountWithoutTax"

      field :unit_discount_display, -> { String }, optional: true, nullable: false, api_name: "unitDiscountDisplay"

      field :unit_discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "unitDiscountInPayoutCurrency"

      field :unit_discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "unitDiscountInPayoutCurrencyDisplay"

      field :unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "unitListPrice"

      field :unit_list_price_display, -> { String }, optional: true, nullable: false, api_name: "unitListPriceDisplay"

      field :unit_list_price_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "unitListPriceInPayoutCurrency"

      field :unit_list_price_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "unitListPriceInPayoutCurrencyDisplay"

      field :unit_price, -> { Float }, optional: true, nullable: false, api_name: "unitPrice"

      field :unit_price_display, -> { String }, optional: true, nullable: false, api_name: "unitPriceDisplay"

      field :unit_price_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "unitPriceInPayoutCurrency"

      field :unit_price_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "unitPriceInPayoutCurrencyDisplay"

      field :unit_price_without_tax, -> { Float }, optional: true, nullable: false, api_name: "unitPriceWithoutTax"

      field :unit_price_without_tax_display, -> { String }, optional: true, nullable: false, api_name: "unitPriceWithoutTaxDisplay"

      field :unit_list_price_without_tax, -> { Float }, optional: true, nullable: false, api_name: "unitListPriceWithoutTax"

      field :unit_list_price_without_tax_display, -> { String }, optional: true, nullable: false, api_name: "unitListPriceWithoutTaxDisplay"

      field :gross_mode_option, -> { String }, optional: true, nullable: true, api_name: "grossModeOption"

      field :tax_mode, -> { String }, optional: true, nullable: false, api_name: "taxMode"

      field :price_detail, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail }, optional: true, nullable: false, api_name: "priceDetail"

      field :quantity_behavior, -> { String }, optional: true, nullable: false, api_name: "quantityBehavior"

      field :quantity_default, -> { Integer }, optional: true, nullable: false, api_name: "quantityDefault"

      field :discount_duration, -> { Integer }, optional: true, nullable: false, api_name: "discountDuration"

      field :cancellation_choice, -> { String }, optional: true, nullable: false, api_name: "cancellationChoice"

      field :start_new_term, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "startNewTerm"

      field :subscription_cancel_disabled, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "subscriptionCancelDisabled"

      field :notifications, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem] }, optional: true, nullable: false

      field :product_descriptions, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions }, optional: true, nullable: false, api_name: "productDescriptions"
    end
  end
end
