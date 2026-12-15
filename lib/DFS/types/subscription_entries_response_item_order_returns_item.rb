# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class SubscriptionEntriesResponseItemOrderReturnsItem < Internal::Types::Model
      field :return_, -> { String }, optional: true, nullable: false, api_name: "return"

      field :amount, -> { Float }, optional: true, nullable: false

      field :amount_display, -> { String }, optional: true, nullable: false, api_name: "amountDisplay"

      field :amount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "amountInPayoutCurrency"

      field :amount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "amountInPayoutCurrencyDisplay"
    end
  end
end
