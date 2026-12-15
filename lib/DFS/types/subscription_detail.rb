# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Detailed information about a subscription in a group.
    class SubscriptionDetail < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :base_subscription_product, -> { String }, optional: true, nullable: false, api_name: "baseSubscriptionProduct"

      field :base_subscription_product_display, -> { String }, optional: true, nullable: false, api_name: "baseSubscriptionProductDisplay"

      field :period_start_date, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDate"

      field :period_start_date_display, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplay"

      field :period_start_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplayISO8601"

      field :next_period_date, -> { Integer }, optional: true, nullable: false, api_name: "nextPeriodDate"

      field :next_period_date_display, -> { String }, optional: true, nullable: false, api_name: "nextPeriodDateDisplay"

      field :next_period_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "nextPeriodDateDisplayISO8601"

      field :co_term_status, -> { String }, optional: true, nullable: false, api_name: "coTermStatus"

      field :renewal_amount, -> { String }, optional: true, nullable: false, api_name: "renewalAmount"
    end
  end
end
