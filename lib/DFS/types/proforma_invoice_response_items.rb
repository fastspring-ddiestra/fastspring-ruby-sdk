# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of the items in the proforma invoice.
    class ProformaInvoiceResponseItems < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :timezone, -> { String }, optional: true, nullable: false

      field :period_start_date, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDate"

      field :period_start_date_display, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplay"

      field :period_start_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplayISO8601"

      field :period_end_date, -> { Integer }, optional: true, nullable: false, api_name: "periodEndDate"

      field :period_end_date_display, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplay"

      field :period_end_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplayISO8601"

      field :end_date, -> { String }, optional: true, nullable: true, api_name: "endDate"

      field :end_date_display, -> { String }, optional: true, nullable: true, api_name: "endDateDisplay"

      field :end_date_display_iso8601, -> { String }, optional: true, nullable: true, api_name: "endDateDisplayISO8601"

      field :remaining_periods, -> { Integer }, optional: true, nullable: false, api_name: "remainingPeriods"

      field :next_charge_date, -> { Integer }, optional: true, nullable: false, api_name: "nextChargeDate"

      field :next_charge_date_display, -> { String }, optional: true, nullable: false, api_name: "nextChargeDateDisplay"

      field :next_charge_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "nextChargeDateDisplayISO8601"

      field :is_proratable, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isProratable"

      field :proration_status, -> { String }, optional: true, nullable: false, api_name: "prorationStatus"

      field :current_plan, -> { DFS::Types::ProformaInvoiceResponseItemsCurrentPlan }, optional: true, nullable: false, api_name: "currentPlan"

      field :proposed_plan, -> { DFS::Types::ProformaInvoiceResponseItemsProposedPlan }, optional: true, nullable: false, api_name: "proposedPlan"

      field :amount_due, -> { DFS::Types::ProformaInvoiceResponseItemsAmountDue }, optional: true, nullable: false, api_name: "amountDue"
    end
  end
end
