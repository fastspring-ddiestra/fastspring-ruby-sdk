# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      class UpdateSubscriptionsRequestSubscriptionsItem < Internal::Types::Model
        field :subscription, -> { String }, optional: false, nullable: false

        field :product, -> { String }, optional: true, nullable: false

        field :quantity, -> { Integer }, optional: true, nullable: false

        field :next_, -> { String }, optional: true, nullable: false, api_name: "next"

        field :end_, -> { String }, optional: true, nullable: false, api_name: "end"

        field :is_end_date_set, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isEndDateSet"

        field :coupons, -> { Internal::Types::Array[String] }, optional: true, nullable: false

        field :addons, -> { Internal::Types::Array[DFS::Subscriptions::Types::UpdateSubscriptionsRequestSubscriptionsItemAddonsItem] }, optional: true, nullable: false

        field :pricing, -> { DFS::Subscriptions::Types::UpdateSubscriptionsRequestSubscriptionsItemPricing }, optional: true, nullable: false

        field :manual_renew, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "manualRenew"

        field :tax_exempt_id, -> { String }, optional: true, nullable: false, api_name: "taxExemptId"

        field :deactivation, -> { String }, optional: true, nullable: true

        field :prorate, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :preview, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :remaining_periods, -> { Integer }, optional: true, nullable: true, api_name: "remainingPeriods"
      end
    end
  end
end
