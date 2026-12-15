# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of the generated proforma invoice.
    class ProformaCreateInvoiceResponseInvoice < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :subscription, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :total_price, -> { DFS::Types::ProformaCreateInvoiceResponseInvoiceTotalPrice }, optional: true, nullable: false

      field :prorated, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :language, -> { String }, optional: true, nullable: false

      field :created_at, -> { String }, optional: true, nullable: false
    end
  end
end
