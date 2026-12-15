# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response schema containing detailed subscription information.
    class GetASubscriptionResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :subscription, -> { String }, optional: true, nullable: false

      field :active, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :state, -> { String }, optional: true, nullable: false

      field :is_subscription_eligible_for_pause_by_buyer, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isSubscriptionEligibleForPauseByBuyer"

      field :is_pause_scheduled, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isPauseScheduled"

      field :changed, -> { Integer }, optional: true, nullable: false

      field :changed_value, -> { Integer }, optional: true, nullable: false, api_name: "changedValue"

      field :changed_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "changedInSeconds"

      field :changed_display, -> { String }, optional: true, nullable: false, api_name: "changedDisplay"

      field :live, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :decline_reason, -> { String }, optional: true, nullable: false, api_name: "declineReason"

      field :payment_method, -> { String }, optional: true, nullable: false, api_name: "paymentMethod"

      field :expiry, -> { String }, optional: true, nullable: false

      field :card_ending, -> { String }, optional: true, nullable: false, api_name: "cardEnding"

      field :card_type, -> { String }, optional: true, nullable: false, api_name: "cardType"

      field :currency, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :sku, -> { String }, optional: true, nullable: false

      field :display, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :adhoc, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :auto_renew, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "autoRenew"

      field :price, -> { Float }, optional: true, nullable: false

      field :price_display, -> { String }, optional: true, nullable: false, api_name: "priceDisplay"

      field :price_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "priceInPayoutCurrency"

      field :price_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "priceInPayoutCurrencyDisplay"

      field :discount, -> { Float }, optional: true, nullable: false

      field :discount_display, -> { String }, optional: true, nullable: false, api_name: "discountDisplay"

      field :discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "discountInPayoutCurrency"

      field :discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "discountInPayoutCurrencyDisplay"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :attributes, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false

      field :addons, -> { Internal::Types::Array[DFS::Types::GetASubscriptionResponseAddonsItem] }, optional: true, nullable: false

      field :next_charge_date, -> { Integer }, optional: true, nullable: true, api_name: "nextChargeDate"
    end
  end
end
