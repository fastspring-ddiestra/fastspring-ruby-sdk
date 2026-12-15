# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Full response returned when retrieving an existing invoice by ID.
    class InvoiceGetResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :acquisition_transaction_id, -> { String }, optional: true, nullable: false, api_name: "acquisitionTransactionId"

      field :acquisition_return_transaction_id, -> { String }, optional: true, nullable: true, api_name: "acquisitionReturnTransactionId"

      field :bank_payment_instruction, -> { String }, optional: true, nullable: true, api_name: "bankPaymentInstruction"

      field :company_name, -> { String }, optional: true, nullable: false, api_name: "companyName"

      field :created_on, -> { String }, optional: true, nullable: false, api_name: "createdOn"

      field :currency, -> { String }, optional: true, nullable: false

      field :customer_reference, -> { String }, optional: true, nullable: true, api_name: "customerReference"

      field :due_date, -> { String }, optional: true, nullable: false, api_name: "dueDate"

      field :egui_number, -> { String }, optional: true, nullable: true, api_name: "eguiNumber"

      field :items, -> { Internal::Types::Array[DFS::Types::InvoiceItem] }, optional: true, nullable: false

      field :status, -> { DFS::Types::InvoiceStatus }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :invoice_order_type, -> { String }, optional: true, nullable: true, api_name: "invoiceOrderType"

      field :invoice_secret, -> { String }, optional: true, nullable: false, api_name: "invoiceSecret"

      field :invoice_type, -> { DFS::Types::InvoiceType }, optional: true, nullable: false, api_name: "invoiceType"

      field :net_terms_days, -> { Integer }, optional: true, nullable: true, api_name: "netTermsDays"

      field :order_approval_type, -> { String }, optional: true, nullable: true, api_name: "orderApprovalType"

      field :order_is_resumable, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "orderIsResumable"

      field :order_reference, -> { String }, optional: true, nullable: false, api_name: "orderReference"

      field :payment_date, -> { String }, optional: true, nullable: true, api_name: "paymentDate"

      field :payment_receiver_address, -> { DFS::Types::Address }, optional: true, nullable: false, api_name: "paymentReceiverAddress"

      field :payment_receiver, -> { DFS::Types::Contact }, optional: true, nullable: false, api_name: "paymentReceiver"

      field :purchaser, -> { DFS::Types::Contact }, optional: true, nullable: false

      field :purchaser_address, -> { DFS::Types::Address }, optional: true, nullable: false, api_name: "purchaserAddress"

      field :purchaser_organization, -> { DFS::Types::Organization }, optional: true, nullable: false, api_name: "purchaserOrganization"

      field :receiver, -> { DFS::Types::Contact }, optional: true, nullable: false

      field :receiver_address, -> { DFS::Types::Address }, optional: true, nullable: false, api_name: "receiverAddress"

      field :receiver_organization, -> { DFS::Types::Organization }, optional: true, nullable: false, api_name: "receiverOrganization"

      field :refunds, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :reminder_date, -> { String }, optional: true, nullable: true, api_name: "reminderDate"

      field :shipping_total, -> { Float }, optional: true, nullable: false, api_name: "shippingTotal"

      field :sub_total, -> { Float }, optional: true, nullable: false, api_name: "subTotal"

      field :site_id, -> { String }, optional: true, nullable: false, api_name: "siteId"

      field :site_main_url, -> { String }, optional: true, nullable: true, api_name: "siteMainUrl"

      field :site_support_email, -> { String }, optional: true, nullable: true, api_name: "siteSupportEmail"

      field :tax_exemption_id, -> { String }, optional: true, nullable: true, api_name: "taxExemptionId"

      field :tax_rate, -> { Float }, optional: true, nullable: false, api_name: "taxRate"

      field :tax_type, -> { String }, optional: true, nullable: false, api_name: "taxType"

      field :total_order_value, -> { Float }, optional: true, nullable: false, api_name: "totalOrderValue"

      field :total_discount_value, -> { Float }, optional: true, nullable: false, api_name: "totalDiscountValue"

      field :total_list_price_value, -> { Float }, optional: true, nullable: true, api_name: "totalListPriceValue"

      field :total_tax_value, -> { Float }, optional: true, nullable: false, api_name: "totalTaxValue"

      field :updated_on, -> { String }, optional: true, nullable: true, api_name: "updatedOn"

      field :version, -> { String }, optional: true, nullable: false

      field :notes, -> { String }, optional: true, nullable: false

      field :tags_json, -> { String }, optional: true, nullable: false, api_name: "tagsJson"
    end
  end
end
