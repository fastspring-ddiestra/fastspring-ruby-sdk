# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Original order details associated with the return.
    class PostReturnsResponseReturnsItemOriginal < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :order, -> { String }, optional: true, nullable: false

      field :reference, -> { String }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :payout_currency, -> { String }, optional: true, nullable: false, api_name: "payoutCurrency"

      field :total, -> { Float }, optional: true, nullable: false

      field :total_display, -> { String }, optional: true, nullable: false, api_name: "totalDisplay"

      field :total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalInPayoutCurrency"

      field :total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "totalInPayoutCurrencyDisplay"

      field :tax, -> { Float }, optional: true, nullable: false

      field :tax_display, -> { String }, optional: true, nullable: false, api_name: "taxDisplay"

      field :tax_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "taxInPayoutCurrency"

      field :tax_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "taxInPayoutCurrencyDisplay"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :notes, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :tags, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false
    end
  end
end
