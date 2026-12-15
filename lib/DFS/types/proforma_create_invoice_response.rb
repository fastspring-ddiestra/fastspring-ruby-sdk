# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ProformaCreateInvoiceResponse < Internal::Types::Model
      field :invoice, -> { DFS::Types::ProformaCreateInvoiceResponseInvoice }, optional: true, nullable: false

      field :proforma_invoice_header, -> { DFS::Types::ProformaCreateInvoiceResponseProformaInvoiceHeader }, optional: true, nullable: false, api_name: "proformaInvoiceHeader"

      field :support_contact, -> { DFS::Types::ProformaCreateInvoiceResponseSupportContact }, optional: true, nullable: false, api_name: "supportContact"

      field :merchant_contact, -> { DFS::Types::ProformaCreateInvoiceResponseMerchantContact }, optional: true, nullable: false, api_name: "merchantContact"

      field :co_term, -> { DFS::Types::ProformaCreateInvoiceResponseCoTerm }, optional: true, nullable: false, api_name: "coTerm"

      field :contact, -> { DFS::Types::ProformaCreateInvoiceResponseContact }, optional: true, nullable: false

      field :items, -> { DFS::Types::ProformaCreateInvoiceResponseItems }, optional: true, nullable: false
    end
  end
end
