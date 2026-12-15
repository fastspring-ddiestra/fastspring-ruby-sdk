# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Proposed plan details.
    class ProformaInvoiceResponseItemsProposedPlan < Internal::Types::Model
      field :display, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :billing_frequency, -> { String }, optional: true, nullable: false, api_name: "billingFrequency"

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

      field :period_start_date, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDate"

      field :period_start_date_display, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplay"

      field :period_start_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplayISO8601"

      field :period_end_date, -> { Integer }, optional: true, nullable: false, api_name: "periodEndDate"

      field :period_end_date_display, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplay"

      field :period_end_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplayISO8601"

      field :proration_utilized_days, -> { Integer }, optional: true, nullable: true, api_name: "prorationUtilizedDays"

      field :proration_remaining_days, -> { Integer }, optional: true, nullable: true, api_name: "prorationRemainingDays"

      field :proration_total_days, -> { Integer }, optional: true, nullable: true, api_name: "prorationTotalDays"

      field :prorated_item_charge, -> { Float }, optional: true, nullable: true, api_name: "proratedItemCharge"

      field :prorated_item_charge_display, -> { String }, optional: true, nullable: true, api_name: "proratedItemChargeDisplay"

      field :prorated_item_credit, -> { Float }, optional: true, nullable: true, api_name: "proratedItemCredit"

      field :prorated_item_credit_display, -> { String }, optional: true, nullable: true, api_name: "proratedItemCreditDisplay"

      field :prorated_item_subtotal, -> { Float }, optional: true, nullable: true, api_name: "proratedItemSubtotal"

      field :prorated_item_subtotal_display, -> { String }, optional: true, nullable: true, api_name: "proratedItemSubtotalDisplay"

      field :prorated_item_tax, -> { Float }, optional: true, nullable: true, api_name: "proratedItemTax"

      field :prorated_item_tax_display, -> { String }, optional: true, nullable: true, api_name: "proratedItemTaxDisplay"

      field :prorated_item_total, -> { Float }, optional: true, nullable: true, api_name: "proratedItemTotal"

      field :prorated_item_total_display, -> { String }, optional: true, nullable: true, api_name: "proratedItemTotalDisplay"

      field :addons, -> { Internal::Types::Array[DFS::Types::ProformaInvoiceResponseItemsProposedPlanAddonsItem] }, optional: true, nullable: false

      field :subscription_subtotal, -> { Float }, optional: true, nullable: false, api_name: "subscriptionSubtotal"

      field :subscription_subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subscriptionSubtotalDisplay"

      field :subscription_tax, -> { Float }, optional: true, nullable: false, api_name: "subscriptionTax"

      field :subscription_tax_display, -> { String }, optional: true, nullable: false, api_name: "subscriptionTaxDisplay"

      field :subscription_total, -> { Float }, optional: true, nullable: false, api_name: "subscriptionTotal"

      field :subscription_total_display, -> { String }, optional: true, nullable: false, api_name: "subscriptionTotalDisplay"

      field :subscription_prorated_charge, -> { Float }, optional: true, nullable: true, api_name: "subscriptionProratedCharge"

      field :subscription_prorated_charge_display, -> { String }, optional: true, nullable: true, api_name: "subscriptionProratedChargeDisplay"

      field :subscription_prorated_credit, -> { Float }, optional: true, nullable: false, api_name: "subscriptionProratedCredit"

      field :subscription_prorated_credit_display, -> { String }, optional: true, nullable: false, api_name: "subscriptionProratedCreditDisplay"
    end
  end
end
