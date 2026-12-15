# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Final calculated totals for the invoice.
    class InvoiceTotals < Internal::Types::Model
      field :payable_total_display, -> { String }, optional: true, nullable: false, api_name: "payableTotalDisplay"

      field :sub_total_display, -> { String }, optional: true, nullable: false, api_name: "subTotalDisplay"

      field :discount_total_display, -> { String }, optional: true, nullable: false, api_name: "discountTotalDisplay"

      field :tax_total_display, -> { String }, optional: true, nullable: false, api_name: "taxTotalDisplay"

      field :shipping_total_display, -> { String }, optional: true, nullable: false, api_name: "shippingTotalDisplay"

      field :tax_exemption_reason, -> { String }, optional: true, nullable: false, api_name: "taxExemptionReason"

      field :payable_total, -> { Float }, optional: true, nullable: false, api_name: "payableTotal"

      field :sub_total, -> { Float }, optional: true, nullable: false, api_name: "subTotal"

      field :discount_total, -> { Float }, optional: true, nullable: false, api_name: "discountTotal"

      field :tax_total, -> { Float }, optional: true, nullable: false, api_name: "taxTotal"

      field :fees_total, -> { Float }, optional: true, nullable: false, api_name: "feesTotal"

      field :shipping_total, -> { Float }, optional: true, nullable: false, api_name: "shippingTotal"

      field :income_total, -> { Float }, optional: true, nullable: false, api_name: "incomeTotal"

      field :payout_fees_total, -> { Float }, optional: true, nullable: false, api_name: "payoutFeesTotal"

      field :payout_tax_total, -> { Float }, optional: true, nullable: false, api_name: "payoutTaxTotal"

      field :payout_total, -> { Float }, optional: true, nullable: false, api_name: "payoutTotal"
    end
  end
end
