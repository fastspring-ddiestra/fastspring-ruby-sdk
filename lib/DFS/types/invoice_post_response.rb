# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Full response returned when retrieving or creating an invoice.
    class InvoicePostResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :acquisition_transaction_id, -> { String }, optional: true, nullable: false, api_name: "acquisitionTransactionId"

      field :company_name, -> { String }, optional: true, nullable: false, api_name: "companyName"

      field :created_on, -> { String }, optional: true, nullable: false, api_name: "createdOn"

      field :currency, -> { String }, optional: true, nullable: false

      field :due_date, -> { String }, optional: true, nullable: false, api_name: "dueDate"

      field :items, -> { Internal::Types::Array[DFS::Types::InvoiceItem] }, optional: true, nullable: false

      field :status, -> { DFS::Types::InvoiceStatus }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :invoice_secret, -> { String }, optional: true, nullable: false, api_name: "invoiceSecret"

      field :invoice_type, -> { DFS::Types::InvoiceType }, optional: true, nullable: false, api_name: "invoiceType"

      field :order_reference, -> { String }, optional: true, nullable: false, api_name: "orderReference"

      field :payment_receiver, -> { DFS::Types::Contact }, optional: true, nullable: false, api_name: "paymentReceiver"

      field :payment_receiver_address, -> { DFS::Types::Address }, optional: true, nullable: false, api_name: "paymentReceiverAddress"

      field :purchaser, -> { DFS::Types::Contact }, optional: true, nullable: false

      field :purchaser_address, -> { DFS::Types::Address }, optional: true, nullable: false, api_name: "purchaserAddress"

      field :purchaser_organization, -> { DFS::Types::Organization }, optional: true, nullable: false, api_name: "purchaserOrganization"

      field :receiver, -> { DFS::Types::Contact }, optional: true, nullable: false

      field :receiver_address, -> { DFS::Types::Address }, optional: true, nullable: false, api_name: "receiverAddress"

      field :receiver_organization, -> { DFS::Types::Organization }, optional: true, nullable: false, api_name: "receiverOrganization"

      field :shipping_total, -> { Float }, optional: true, nullable: false, api_name: "shippingTotal"

      field :sub_total, -> { Float }, optional: true, nullable: false, api_name: "subTotal"

      field :site_id, -> { String }, optional: true, nullable: false, api_name: "siteId"

      field :tax_rate, -> { Float }, optional: true, nullable: false, api_name: "taxRate"

      field :tax_type, -> { String }, optional: true, nullable: false, api_name: "taxType"

      field :total_order_value, -> { Float }, optional: true, nullable: false, api_name: "totalOrderValue"

      field :total_discount_value, -> { Float }, optional: true, nullable: false, api_name: "totalDiscountValue"

      field :total_tax_value, -> { Float }, optional: true, nullable: false, api_name: "totalTaxValue"

      field :version, -> { String }, optional: true, nullable: false

      field :notes, -> { String }, optional: true, nullable: false

      field :payment_invoice_web_link, -> { String }, optional: true, nullable: false, api_name: "paymentInvoiceWebLink"

      field :payment_invoice_pdf_link, -> { String }, optional: true, nullable: false, api_name: "paymentInvoicePdfLink"

      field :payment_invoice_web_pay_link, -> { String }, optional: true, nullable: false, api_name: "paymentInvoiceWebPayLink"

      field :payment_currency_code, -> { String }, optional: true, nullable: false, api_name: "paymentCurrencyCode"

      field :payment_order_reference, -> { String }, optional: true, nullable: false, api_name: "paymentOrderReference"

      field :payment_due_date, -> { String }, optional: true, nullable: false, api_name: "paymentDueDate"

      field :payment_totals, -> { DFS::Types::InvoiceTotals }, optional: true, nullable: false, api_name: "paymentTotals"

      field :tags_json, -> { String }, optional: true, nullable: false, api_name: "tagsJson"
    end
  end
end
