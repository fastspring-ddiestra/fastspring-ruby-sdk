# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Applied tax details for the item.
    class TaxDetail < Internal::Types::Model
      field :jurisdiction, -> { String }, optional: true, nullable: false

      field :tax_code, -> { String }, optional: true, nullable: false, api_name: "taxCode"

      field :tax_type, -> { String }, optional: true, nullable: false, api_name: "taxType"

      field :tax_rate, -> { Float }, optional: true, nullable: false, api_name: "taxRate"

      field :tax_percent, -> { Float }, optional: true, nullable: false, api_name: "taxPercent"

      field :tax_price, -> { Float }, optional: true, nullable: false, api_name: "taxPrice"

      field :tax_price_display, -> { String }, optional: true, nullable: false, api_name: "taxPriceDisplay"
    end
  end
end
