# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemTaxesItem < Internal::Types::Model
      field :tax_value, -> { Float }, optional: true, nullable: false, api_name: "taxValue"

      field :total_taxable, -> { Float }, optional: true, nullable: false, api_name: "totalTaxable"
    end
  end
end
