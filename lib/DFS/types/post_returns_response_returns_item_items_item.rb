# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostReturnsResponseReturnsItemItemsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :quantity, -> { Float }, optional: true, nullable: false

      field :display, -> { String }, optional: true, nullable: false

      field :sku, -> { String }, optional: true, nullable: true

      field :refund_type, -> { String }, optional: true, nullable: false, api_name: "refundType"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :attributes, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false

      field :withholdings, -> { DFS::Types::PostReturnsResponseReturnsItemItemsItemWithholdings }, optional: true, nullable: false
    end
  end
end
