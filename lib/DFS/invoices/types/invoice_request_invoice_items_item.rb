# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Invoices
    module Types
      class InvoiceRequestInvoiceItemsItem < Internal::Types::Model
        field :product_path, -> { String }, optional: false, nullable: false, api_name: "productPath"

        field :quantity, -> { Integer }, optional: false, nullable: false

        field :sku, -> { String }, optional: true, nullable: false

        field :use_catalog_pricing, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "useCatalogPricing"

        field :display, -> { String }, optional: true, nullable: false

        field :summary, -> { String }, optional: true, nullable: false

        field :extended_item_description, -> { String }, optional: true, nullable: false, api_name: "extendedItemDescription"
      end
    end
  end
end
