# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of the items in the proforma invoice.
    class ProformaCreateInvoiceResponseItems < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :price, -> { DFS::Types::ProformaCreateInvoiceResponseItemsPrice }, optional: true, nullable: false
    end
  end
end
