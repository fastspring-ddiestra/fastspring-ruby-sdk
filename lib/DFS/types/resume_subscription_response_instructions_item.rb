# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ResumeSubscriptionResponseInstructionsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :type, -> { String }, optional: true, nullable: false

      field :is_not_trial, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isNotTrial"

      field :period_start_date, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDate"

      field :period_start_date_value, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDateValue"

      field :period_start_date_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDateInSeconds"

      field :period_start_date_display, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplay"

      field :period_start_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplayISO8601"

      field :period_end_date, -> { Integer }, optional: true, nullable: false, api_name: "periodEndDate"

      field :period_end_date_value, -> { Integer }, optional: true, nullable: false, api_name: "periodEndDateValue"

      field :period_end_date_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "periodEndDateInSeconds"

      field :period_end_date_display, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplay"

      field :period_end_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplayISO8601"

      field :interval_unit, -> { String }, optional: true, nullable: false, api_name: "intervalUnit"

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

      field :discount_percent, -> { Float }, optional: true, nullable: false, api_name: "discountPercent"

      field :discount_percent_value, -> { Float }, optional: true, nullable: false, api_name: "discountPercentValue"

      field :discount_percent_display, -> { String }, optional: true, nullable: false, api_name: "discountPercentDisplay"

      field :discount_total, -> { Float }, optional: true, nullable: false, api_name: "discountTotal"

      field :discount_total_display, -> { String }, optional: true, nullable: false, api_name: "discountTotalDisplay"

      field :discount_total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "discountTotalInPayoutCurrency"

      field :discount_total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "discountTotalInPayoutCurrencyDisplay"

      field :unit_discount, -> { Float }, optional: true, nullable: false, api_name: "unitDiscount"

      field :unit_discount_display, -> { String }, optional: true, nullable: false, api_name: "unitDiscountDisplay"

      field :unit_discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "unitDiscountInPayoutCurrency"

      field :unit_discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "unitDiscountInPayoutCurrencyDisplay"

      field :price, -> { Float }, optional: true, nullable: false

      field :price_display, -> { String }, optional: true, nullable: false, api_name: "priceDisplay"

      field :price_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "priceInPayoutCurrency"

      field :price_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "priceInPayoutCurrencyDisplay"

      field :price_total, -> { Float }, optional: true, nullable: false, api_name: "priceTotal"

      field :price_total_display, -> { String }, optional: true, nullable: false, api_name: "priceTotalDisplay"

      field :price_total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "priceTotalInPayoutCurrency"

      field :price_total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "priceTotalInPayoutCurrencyDisplay"

      field :unit_price, -> { Float }, optional: true, nullable: false, api_name: "unitPrice"

      field :unit_price_display, -> { String }, optional: true, nullable: false, api_name: "unitPriceDisplay"

      field :unit_price_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "unitPriceInPayoutCurrency"

      field :unit_price_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "unitPriceInPayoutCurrencyDisplay"

      field :total, -> { Float }, optional: true, nullable: false

      field :total_display, -> { String }, optional: true, nullable: false, api_name: "totalDisplay"

      field :total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalInPayoutCurrency"

      field :total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "totalInPayoutCurrencyDisplay"

      field :total_with_taxes, -> { Float }, optional: true, nullable: false, api_name: "totalWithTaxes"

      field :total_with_taxes_display, -> { String }, optional: true, nullable: false, api_name: "totalWithTaxesDisplay"

      field :total_with_taxes_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalWithTaxesInPayoutCurrency"

      field :total_with_taxes_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "totalWithTaxesInPayoutCurrencyDisplay"
    end
  end
end
