# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class InvoiceItemItemTaxesItem < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :item_id, -> { String }, optional: true, nullable: false, api_name: "itemId"

      field :value, -> { Float }, optional: true, nullable: false

      field :tax_rate, -> { Float }, optional: true, nullable: false, api_name: "taxRate"

      field :from_gross, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "fromGross"

      field :description, -> { String }, optional: true, nullable: false

      field :tax_type, -> { String }, optional: true, nullable: false, api_name: "taxType"
    end
  end
end
