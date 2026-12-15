# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of a single item in the invoice.
    class InvoiceItem < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :acquisition_transaction_item_id, -> { String }, optional: true, nullable: false, api_name: "acquisitionTransactionItemId"

      field :display, -> { String }, optional: true, nullable: false

      field :invoice_id, -> { String }, optional: true, nullable: false, api_name: "invoiceId"

      field :parent_id, -> { String }, optional: true, nullable: false, api_name: "parentId"

      field :child_items, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "childItems"

      field :product_format, -> { String }, optional: true, nullable: false, api_name: "productFormat"

      field :product_path, -> { String }, optional: true, nullable: false, api_name: "productPath"

      field :product_type, -> { String }, optional: true, nullable: false, api_name: "productType"

      field :list_price, -> { Float }, optional: true, nullable: false, api_name: "listPrice"

      field :free_trial_period, -> { String }, optional: true, nullable: false, api_name: "freeTrialPeriod"

      field :period, -> { String }, optional: true, nullable: false

      field :period_count, -> { Integer }, optional: true, nullable: false, api_name: "periodCount"

      field :period_end_date, -> { String }, optional: true, nullable: false, api_name: "periodEndDate"

      field :period_price, -> { Float }, optional: true, nullable: false, api_name: "periodPrice"

      field :shipping_price, -> { Float }, optional: true, nullable: false, api_name: "shippingPrice"

      field :total_pre_shipping_price, -> { Float }, optional: true, nullable: false, api_name: "totalPreShippingPrice"

      field :item_taxes, -> { Internal::Types::Array[DFS::Types::InvoiceItemItemTaxesItem] }, optional: true, nullable: false, api_name: "itemTaxes"

      field :subscription, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :auto_renew, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "autoRenew"

      field :tax_exempt, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "taxExempt"

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :sibling_position, -> { Integer }, optional: true, nullable: false, api_name: "siblingPosition"

      field :extended_item_description, -> { String }, optional: true, nullable: false, api_name: "extendedItemDescription"
    end
  end
end
