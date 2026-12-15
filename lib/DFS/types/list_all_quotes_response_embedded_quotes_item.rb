# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItem < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :buyer_generated, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "buyerGenerated"

      field :copy_notes_to_invoice, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "copyNotesToInvoice"

      field :coupon, -> { String }, optional: true, nullable: true

      field :created, -> { String }, optional: true, nullable: false

      field :created_by, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemCreatedBy }, optional: true, nullable: false, api_name: "createdBy"

      field :currency, -> { String }, optional: true, nullable: false

      field :discount, -> { Float }, optional: true, nullable: false

      field :discount_display, -> { String }, optional: true, nullable: false, api_name: "discountDisplay"

      field :discount_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "discountInPayoutCurrency"

      field :discount_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "discountInPayoutCurrencyDisplay"

      field :expires, -> { String }, optional: true, nullable: false

      field :expiration_date_days, -> { Integer }, optional: true, nullable: false, api_name: "expirationDateDays"

      field :fulfillment_term, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemFulfillmentTerm }, optional: true, nullable: false, api_name: "fulfillmentTerm"

      field :items, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItem] }, optional: true, nullable: false

      field :name, -> { String }, optional: true, nullable: false

      field :notes, -> { String }, optional: true, nullable: true

      field :net_terms_days, -> { Integer }, optional: true, nullable: false, api_name: "netTermsDays"

      field :quote_url, -> { String }, optional: true, nullable: false, api_name: "quoteUrl"

      field :recipient, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemRecipient }, optional: true, nullable: false

      field :recipient_address, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemRecipientAddress }, optional: true, nullable: false, api_name: "recipientAddress"

      field :site_id, -> { String }, optional: true, nullable: false, api_name: "siteId"

      field :status, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemStatus }, optional: true, nullable: false

      field :status_history, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemStatusHistoryItem] }, optional: true, nullable: false, api_name: "statusHistory"

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :subtotal_display, -> { String }, optional: true, nullable: false, api_name: "subtotalDisplay"

      field :subtotal_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrency"

      field :subtotal_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "subtotalInPayoutCurrencyDisplay"

      field :tags, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemTagsItem] }, optional: true, nullable: false

      field :tax, -> { Float }, optional: true, nullable: false

      field :tax_rate, -> { Float }, optional: true, nullable: false, api_name: "taxRate"

      field :tax_type, -> { String }, optional: true, nullable: false, api_name: "taxType"

      field :total, -> { Float }, optional: true, nullable: false

      field :total_display, -> { String }, optional: true, nullable: false, api_name: "totalDisplay"

      field :total_in_payout_currency, -> { Float }, optional: true, nullable: false, api_name: "totalInPayoutCurrency"

      field :total_in_payout_currency_display, -> { String }, optional: true, nullable: false, api_name: "totalInPayoutCurrencyDisplay"

      field :updated, -> { String }, optional: true, nullable: false

      field :tax_id, -> { String }, optional: true, nullable: true, api_name: "taxId"

      field :source, -> { String }, optional: true, nullable: false

      field :source_ip, -> { String }, optional: true, nullable: true, api_name: "sourceIP"

      field :order_reference, -> { String }, optional: true, nullable: true, api_name: "orderReference"

      field :is_gross_tax, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "isGrossTax"

      field :invoice_id, -> { String }, optional: true, nullable: true, api_name: "invoiceId"
    end
  end
end
