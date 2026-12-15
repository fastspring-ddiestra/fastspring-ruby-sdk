# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of proration calculations, if applicable.
    class UpdateSubscriptionResponseSubscriptionsItemProration < Internal::Types::Model
      field :product_path, -> { String }, optional: true, nullable: false, api_name: "productPath"

      field :currency, -> { String }, optional: true, nullable: false

      field :next_period_start_date, -> { String }, optional: true, nullable: false, api_name: "nextPeriodStartDate"

      field :next_period_end_date, -> { String }, optional: true, nullable: false, api_name: "nextPeriodEndDate"

      field :previous_remaining_days, -> { Float }, optional: true, nullable: false, api_name: "previousRemainingDays"

      field :period_past_days, -> { Float }, optional: true, nullable: false, api_name: "periodPastDays"

      field :next_remaining_days, -> { Float }, optional: true, nullable: false, api_name: "nextRemainingDays"

      field :regular_period, -> { DFS::Types::UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod }, optional: true, nullable: false, api_name: "regularPeriod"

      field :next_price_per_period, -> { DFS::Types::UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod }, optional: true, nullable: false, api_name: "nextPricePerPeriod"

      field :previous_price_per_period, -> { DFS::Types::UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod }, optional: true, nullable: false, api_name: "previousPricePerPeriod"

      field :utilized_amount, -> { Float }, optional: true, nullable: false, api_name: "utilizedAmount"

      field :credit_amount, -> { Float }, optional: true, nullable: false, api_name: "creditAmount"

      field :prorated_amount, -> { Float }, optional: true, nullable: false, api_name: "proratedAmount"

      field :charge_amount, -> { Float }, optional: true, nullable: false, api_name: "chargeAmount"

      field :prorate_adjustment, -> { Float }, optional: true, nullable: false, api_name: "prorateAdjustment"

      field :refund_amount, -> { Float }, optional: true, nullable: false, api_name: "refundAmount"
    end
  end
end
