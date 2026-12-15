# frozen_string_literal: true

module DFS
  module Invoices
    module Types
      class InvoiceRequest < Internal::Types::Model
        field :currency_code, -> { String }, optional: false, nullable: false, api_name: "currencyCode"

        field :language_code, -> { String }, optional: true, nullable: false, api_name: "languageCode"

        field :auto_convert_payment_currency, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "autoConvertPaymentCurrency"

        field :contacts, -> { Internal::Types::Array[DFS::Invoices::Types::InvoiceRequestContactsItem] }, optional: false, nullable: false

        field :due_date, -> { String }, optional: true, nullable: false, api_name: "dueDate"

        field :invoice_note, -> { String }, optional: true, nullable: false, api_name: "invoiceNote"

        field :invoice_items, -> { Internal::Types::Array[DFS::Invoices::Types::InvoiceRequestInvoiceItemsItem] }, optional: false, nullable: false, api_name: "invoiceItems"

        field :payment_method, -> { String }, optional: false, nullable: false, api_name: "paymentMethod"

        field :mode, -> { DFS::Invoices::Types::InvoiceRequestMode }, optional: false, nullable: false

        field :tags_json, -> { String }, optional: true, nullable: false, api_name: "tagsJson"
      end
    end
  end
end
