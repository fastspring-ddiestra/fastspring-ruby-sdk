# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class TaxGroup < Internal::Types::Model
      field :country, -> { String }, optional: false, nullable: false

      field :currency, -> { String }, optional: false, nullable: false

      field :zip, -> { String }, optional: true, nullable: false

      field :items, -> { Internal::Types::Array[DFS::Types::TaxGroupItem] }, optional: false, nullable: false
    end
  end
end
