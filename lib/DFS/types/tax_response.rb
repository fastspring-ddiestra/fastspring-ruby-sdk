# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Wrapper object for preview results with pagination and pricing mode metadata.
    class TaxResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :page, -> { Integer }, optional: true, nullable: false

      field :limit, -> { Integer }, optional: true, nullable: false

      field :total_items, -> { Integer }, optional: true, nullable: false, api_name: "totalItems"

      field :total_pages, -> { Integer }, optional: true, nullable: false, api_name: "totalPages"

      field :price_mode, -> { String }, optional: true, nullable: false, api_name: "priceMode"

      field :results, -> { Internal::Types::Array[DFS::Types::TaxResult] }, optional: true, nullable: false
    end
  end
end
