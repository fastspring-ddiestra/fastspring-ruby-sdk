# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Per-item preview result. An item that was evaluated has `productPath`, the prices and `tax`;
    # an item that could not be evaluated has only `error`.
    class TaxResultItem < Internal::Types::Model
      field :product_path, -> { String }, optional: true, nullable: false, api_name: "productPath"

      field :list_price, -> { Float }, optional: true, nullable: false, api_name: "listPrice"

      field :list_price_display, -> { String }, optional: true, nullable: false, api_name: "listPriceDisplay"

      field :tax, -> { DFS::Types::TaxDetail }, optional: true, nullable: false

      field :product_total, -> { DFS::Types::ProductTotal }, optional: true, nullable: false, api_name: "productTotal"

      field :error, -> { DFS::Types::TaxResultItemError }, optional: true, nullable: false
    end
  end
end
