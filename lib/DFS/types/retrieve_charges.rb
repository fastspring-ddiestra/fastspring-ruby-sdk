# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class RetrieveCharges < Internal::Types::Model
      field :currency, -> { String }, optional: true, nullable: false

      field :total, -> { Float }, optional: true, nullable: false

      field :payout_currency, -> { String }, optional: true, nullable: false, api_name: "payoutCurrency"

      field :total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalInPayoutCurrency"

      field :status, -> { DFS::Types::RetrieveChargesStatus }, optional: true, nullable: false

      field :order, -> { String }, optional: true, nullable: false

      field :order_reference, -> { String }, optional: true, nullable: false, api_name: "orderReference"

      field :subscription, -> { String }, optional: true, nullable: true

      field :timestamp, -> { Integer }, optional: true, nullable: false

      field :timestamp_value, -> { Integer }, optional: true, nullable: false, api_name: "timestampValue"

      field :timestamp_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "timestampInSeconds"

      field :timestamp_display, -> { String }, optional: true, nullable: false, api_name: "timestampDisplay"

      field :timestamp_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "timestampDisplayISO8601"
    end
  end
end
