# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetOrdersByID < Internal::Types::Model
      field :order, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :reference, -> { String }, optional: true, nullable: false

      field :buyer_reference, -> { String }, optional: true, nullable: true, api_name: "buyerReference"

      field :ip_address, -> { String }, optional: true, nullable: false, api_name: "ipAddress"

      field :completed, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :changed, -> { Integer }, optional: true, nullable: false

      field :changed_value, -> { Integer }, optional: true, nullable: false, api_name: "changedValue"

      field :changed_in_seconds, -> { Integer }, optional: true, nullable: false, api_name: "changedInSeconds"

      field :changed_display, -> { String }, optional: true, nullable: false, api_name: "changedDisplay"

      field :changed_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "changedDisplayISO8601"

      field :changed_display_email_enhancements, -> { String }, optional: true, nullable: false, api_name: "changedDisplayEmailEnhancements"

      field :changed_display_email_enhancements_with_time, -> { String }, optional: true, nullable: false, api_name: "changedDisplayEmailEnhancementsWithTime"

      field :language, -> { String }, optional: true, nullable: false

      field :live, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :payout_currency, -> { String }, optional: true, nullable: false, api_name: "payoutCurrency"

      field :quote, -> { String }, optional: true, nullable: false

      field :invoice_url, -> { String }, optional: true, nullable: false, api_name: "invoiceUrl"

      field :payment_method_type, -> { String }, optional: true, nullable: false, api_name: "paymentMethodType"

      field :changed_date, -> { String }, optional: true, nullable: false, api_name: "changedDate"

      field :changed_date_display, -> { String }, optional: true, nullable: false, api_name: "changedDateDisplay"

      field :changed_date_value, -> { Integer }, optional: true, nullable: false, api_name: "changedDateValue"

      field :last_four_digits, -> { String }, optional: true, nullable: false, api_name: "lastFourDigits"

      field :payment_method_email, -> { String }, optional: true, nullable: false, api_name: "paymentMethodEmail"

      field :discount_total_display, -> { String }, optional: true, nullable: false, api_name: "discountTotalDisplay"

      field :site_id, -> { String }, optional: true, nullable: false, api_name: "siteId"

      field :account, -> { String }, optional: true, nullable: false

      field :total, -> { Float }, optional: true, nullable: false

      field :total_display, -> { String }, optional: true, nullable: false, api_name: "totalDisplay"

      field :total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalInPayoutCurrency"

      field :total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "totalInPayoutCurrencyDisplay"

      field :tax, -> { Float }, optional: true, nullable: false

      field :tax_display, -> { String }, optional: true, nullable: false, api_name: "taxDisplay"

      field :tax_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "taxInPayoutCurrency"

      field :tax_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "taxInPayoutCurrencyDisplay"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :discount, -> { Float }, optional: true, nullable: false

      field :discount_display, -> { String }, optional: true, nullable: false, api_name: "discountDisplay"

      field :discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "discountInPayoutCurrency"

      field :discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "discountInPayoutCurrencyDisplay"

      field :discount_with_tax, -> { Float }, optional: true, nullable: false, api_name: "discountWithTax"

      field :discount_with_tax_display, -> { String }, optional: true, nullable: false, api_name: "discountWithTaxDisplay"

      field :discount_with_tax_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "discountWithTaxInPayoutCurrency"

      field :discount_with_tax_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "discountWithTaxInPayoutCurrencyDisplay"

      field :bill_descriptor, -> { String }, optional: true, nullable: false, api_name: "billDescriptor"

      field :payment, -> { DFS::Types::GetOrdersByIDPayment }, optional: true, nullable: false

      field :customer, -> { DFS::Types::GetOrdersByIDCustomer }, optional: true, nullable: false

      field :address, -> { DFS::Types::GetOrdersByIDAddress }, optional: true, nullable: false

      field :recipients, -> { Internal::Types::Array[DFS::Types::GetOrdersByIDRecipientsItem] }, optional: true, nullable: false

      field :notes, -> { Internal::Types::Array[DFS::Types::GetOrdersByIDNotesItem] }, optional: true, nullable: false

      field :items, -> { Internal::Types::Array[DFS::Types::GetOrdersByIDItemsItem] }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false
    end
  end
end
