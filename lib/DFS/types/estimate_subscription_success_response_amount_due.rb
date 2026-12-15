# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of the amount due for the proration.
    class EstimateSubscriptionSuccessResponseAmountDue < Internal::Types::Model
      field :proration_subtotal, -> { Float }, optional: true, nullable: false, api_name: "prorationSubtotal"

      field :proration_subtotal_display, -> { String }, optional: true, nullable: false, api_name: "prorationSubtotalDisplay"

      field :proration_tax, -> { Float }, optional: true, nullable: false, api_name: "prorationTax"

      field :proration_tax_display, -> { String }, optional: true, nullable: false, api_name: "prorationTaxDisplay"

      field :total_amount_due, -> { Float }, optional: true, nullable: false, api_name: "totalAmountDue"

      field :total_amount_due_display, -> { String }, optional: true, nullable: false, api_name: "totalAmountDueDisplay"

      field :next_charge_date, -> { Integer }, optional: true, nullable: false, api_name: "nextChargeDate"

      field :next_charge_date_display, -> { String }, optional: true, nullable: false, api_name: "nextChargeDateDisplay"

      field :next_charge_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "nextChargeDateDisplayISO8601"

      field :next_charge_amount, -> { Float }, optional: true, nullable: false, api_name: "nextChargeAmount"

      field :next_charge_amount_display, -> { String }, optional: true, nullable: false, api_name: "nextChargeAmountDisplay"
    end
  end
end
