# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ProformaInvoiceResponse < Internal::Types::Model
      field :proforma_invoice_header, -> { DFS::Types::ProformaInvoiceResponseProformaInvoiceHeader }, optional: true, nullable: false, api_name: "proformaInvoiceHeader"

      field :support_contact, -> { DFS::Types::ProformaInvoiceResponseSupportContact }, optional: true, nullable: false, api_name: "supportContact"

      field :merchant_contact, -> { DFS::Types::ProformaInvoiceResponseMerchantContact }, optional: true, nullable: false, api_name: "merchantContact"

      field :contact, -> { DFS::Types::ProformaInvoiceResponseContact }, optional: true, nullable: false

      field :items, -> { DFS::Types::ProformaInvoiceResponseItems }, optional: true, nullable: false
    end
  end
end
