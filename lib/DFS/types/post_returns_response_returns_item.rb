# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostReturnsResponseReturnsItem < Internal::Types::Model
      field :return_, -> { String }, optional: true, nullable: false, api_name: "return"

      field :quote, -> { String }, optional: true, nullable: true

      field :reference, -> { String }, optional: true, nullable: false

      field :completed, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :changed, -> { Float }, optional: true, nullable: false

      field :changed_value, -> { Float }, optional: true, nullable: false, api_name: "changedValue"

      field :changed_in_seconds, -> { Float }, optional: true, nullable: false, api_name: "changedInSeconds"

      field :changed_display, -> { String }, optional: true, nullable: false, api_name: "changedDisplay"

      field :changed_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "changedDisplayISO8601"

      field :live, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :account, -> { String }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :payout_currency, -> { String }, optional: true, nullable: false, api_name: "payoutCurrency"

      field :total_return, -> { Float }, optional: true, nullable: false, api_name: "totalReturn"

      field :total_return_display, -> { String }, optional: true, nullable: false, api_name: "totalReturnDisplay"

      field :total_return_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalReturnInPayoutCurrency"

      field :total_return_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "totalReturnInPayoutCurrencyDisplay"

      field :tax, -> { Float }, optional: true, nullable: false

      field :tax_display, -> { String }, optional: true, nullable: false, api_name: "taxDisplay"

      field :tax_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "taxInPayoutCurrency"

      field :tax_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "taxInPayoutCurrencyDisplay"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :total_refund_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalRefundInPayoutCurrency"

      field :payment, -> { DFS::Types::PostReturnsResponseReturnsItemPayment }, optional: true, nullable: false

      field :reason, -> { String }, optional: true, nullable: false

      field :note, -> { String }, optional: true, nullable: false

      field :type, -> { String }, optional: true, nullable: false

      field :refund_performer_type, -> { String }, optional: true, nullable: false, api_name: "refundPerformerType"

      field :refund_source_component, -> { String }, optional: true, nullable: false, api_name: "refundSourceComponent"

      field :original, -> { DFS::Types::PostReturnsResponseReturnsItemOriginal }, optional: true, nullable: false

      field :customer, -> { DFS::Types::PostReturnsResponseReturnsItemCustomer }, optional: true, nullable: false

      field :items, -> { Internal::Types::Array[DFS::Types::PostReturnsResponseReturnsItemItemsItem] }, optional: true, nullable: false

      field :refund_performer, -> { String }, optional: true, nullable: false, api_name: "refundPerformer"

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false
    end
  end
end
