# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ProformaInvoiceResponseItemsProposedPlanAddonsItem < Internal::Types::Model
      field :display, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :price, -> { Float }, optional: true, nullable: false

      field :price_display, -> { String }, optional: true, nullable: false, api_name: "priceDisplay"

      field :discount, -> { Float }, optional: true, nullable: false

      field :discount_display, -> { String }, optional: true, nullable: false, api_name: "discountDisplay"

      field :discounts, -> { Internal::Types::Array[DFS::Types::DiscountAddOn] }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :tax, -> { Float }, optional: true, nullable: false

      field :tax_display, -> { String }, optional: true, nullable: false, api_name: "taxDisplay"

      field :total, -> { Float }, optional: true, nullable: false

      field :total_display, -> { String }, optional: true, nullable: false, api_name: "totalDisplay"

      field :tax_percent, -> { Float }, optional: true, nullable: false, api_name: "taxPercent"

      field :tax_percent_display, -> { String }, optional: true, nullable: false, api_name: "taxPercentDisplay"

      field :prorated_item_charge, -> { Float }, optional: true, nullable: false, api_name: "proratedItemCharge"

      field :prorated_item_charge_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemChargeDisplay"

      field :prorated_item_credit, -> { Float }, optional: true, nullable: false, api_name: "proratedItemCredit"

      field :prorated_item_credit_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemCreditDisplay"

      field :prorated_item_subtotal, -> { Float }, optional: true, nullable: false, api_name: "proratedItemSubtotal"

      field :prorated_item_subtotal_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemSubtotalDisplay"

      field :prorated_item_tax, -> { Float }, optional: true, nullable: false, api_name: "proratedItemTax"

      field :prorated_item_tax_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemTaxDisplay"

      field :prorated_item_total, -> { Float }, optional: true, nullable: false, api_name: "proratedItemTotal"

      field :prorated_item_total_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemTotalDisplay"
    end
  end
end
