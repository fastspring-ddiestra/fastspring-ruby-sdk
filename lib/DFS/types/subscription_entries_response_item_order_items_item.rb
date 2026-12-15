# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class SubscriptionEntriesResponseItemOrderItemsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :display, -> { String }, optional: true, nullable: false

      field :sku, -> { String }, optional: true, nullable: false

      field :image_url, -> { String }, optional: true, nullable: true, api_name: "imageUrl"

      field :short_display, -> { String }, optional: true, nullable: false, api_name: "shortDisplay"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :attributes, -> { DFS::Types::SubscriptionEntriesResponseItemOrderItemsItemAttributes }, optional: true, nullable: false

      field :discount, -> { Float }, optional: true, nullable: false

      field :discount_display, -> { String }, optional: true, nullable: false, api_name: "discountDisplay"

      field :discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "discountInPayoutCurrency"

      field :discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "discountInPayoutCurrencyDisplay"

      field :is_subscription, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isSubscription"

      field :subscription, -> { String }, optional: true, nullable: false

      field :fulfillments, -> { DFS::Types::SubscriptionEntriesResponseItemOrderItemsItemFulfillments }, optional: true, nullable: false

      field :withholdings, -> { DFS::Types::SubscriptionEntriesResponseItemOrderItemsItemWithholdings }, optional: true, nullable: false

      field :prorated_item_change_amount, -> { Float }, optional: true, nullable: false, api_name: "proratedItemChangeAmount"

      field :prorated_item_change_amount_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemChangeAmountDisplay"

      field :prorated_item_change_amount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "proratedItemChangeAmountInPayoutCurrency"

      field :prorated_item_change_amount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemChangeAmountInPayoutCurrencyDisplay"

      field :prorated_item_prorated_charge, -> { Float }, optional: true, nullable: false, api_name: "proratedItemProratedCharge"

      field :prorated_item_prorated_charge_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemProratedChargeDisplay"

      field :prorated_item_prorated_charge_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "proratedItemProratedChargeInPayoutCurrency"

      field :prorated_item_prorated_charge_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemProratedChargeInPayoutCurrencyDisplay"

      field :prorated_item_credit_amount, -> { Float }, optional: true, nullable: false, api_name: "proratedItemCreditAmount"

      field :prorated_item_credit_amount_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemCreditAmountDisplay"

      field :prorated_item_credit_amount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "proratedItemCreditAmountInPayoutCurrency"

      field :prorated_item_credit_amount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemCreditAmountInPayoutCurrencyDisplay"

      field :prorated_item_tax_amount, -> { Float }, optional: true, nullable: false, api_name: "proratedItemTaxAmount"

      field :prorated_item_tax_amount_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemTaxAmountDisplay"

      field :prorated_item_tax_amount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "proratedItemTaxAmountInPayoutCurrency"

      field :prorated_item_tax_amount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemTaxAmountInPayoutCurrencyDisplay"

      field :prorated_item_total, -> { Float }, optional: true, nullable: false, api_name: "proratedItemTotal"

      field :prorated_item_total_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemTotalDisplay"

      field :prorated_item_total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "proratedItemTotalInPayoutCurrency"

      field :prorated_item_total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemTotalInPayoutCurrencyDisplay"
    end
  end
end
