# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Preview output for a single region (country + currency).
    class TaxResult < Internal::Types::Model
      field :country, -> { String }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :zip, -> { String }, optional: true, nullable: false

      field :total_group_items, -> { Integer }, optional: true, nullable: false, api_name: "totalGroupItems"

      field :items, -> { Internal::Types::Array[DFS::Types::TaxResultItem] }, optional: true, nullable: false
    end
  end
end
