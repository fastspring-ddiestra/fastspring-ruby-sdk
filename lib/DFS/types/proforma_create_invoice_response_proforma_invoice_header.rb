# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Header details of the proforma invoice.
    class ProformaCreateInvoiceResponseProformaInvoiceHeader < Internal::Types::Model
      field :currency, -> { String }, optional: true, nullable: false

      field :timezone, -> { String }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :logo_url, -> { String }, optional: true, nullable: false, api_name: "logoUrl"

      field :pro_forma_invoice_creation_date, -> { Integer }, optional: true, nullable: false, api_name: "proFormaInvoiceCreationDate"

      field :pro_forma_invoice_creation_date_display, -> { String }, optional: true, nullable: false, api_name: "proFormaInvoiceCreationDateDisplay"

      field :pro_forma_invoice_creation_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "proFormaInvoiceCreationDateDisplayISO8601"

      field :pro_forma_invoice_expiration_date, -> { Integer }, optional: true, nullable: false, api_name: "proFormaInvoiceExpirationDate"

      field :pro_forma_invoice_expiration_date_display, -> { String }, optional: true, nullable: false, api_name: "proFormaInvoiceExpirationDateDisplay"

      field :pro_forma_invoice_expiration_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "proFormaInvoiceExpirationDateDisplayISO8601"
    end
  end
end
