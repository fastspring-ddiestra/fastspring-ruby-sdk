# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response containing pricing and proration estimates.
    class CoTermEstimateResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :co_term_group_id, -> { String }, optional: true, nullable: false, api_name: "coTermGroupId"

      field :account, -> { String }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :utc, -> { String }, optional: true, nullable: false, api_name: "UTC"

      field :period_start_date, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDate"

      field :period_start_date_display, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplay"

      field :period_start_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplayISO8601"

      field :period_end_date, -> { Integer }, optional: true, nullable: false, api_name: "periodEndDate"

      field :period_end_date_display, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplay"

      field :period_end_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplayISO8601"

      field :subscriptions, -> { Internal::Types::Array[DFS::Types::SubscriptionEstimate] }, optional: true, nullable: false

      field :amount_due_total, -> { DFS::Types::AmountDue }, optional: true, nullable: false, api_name: "amountDueTotal"
    end
  end
end
