# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing container for overrides and virtual/non-catalog items.
    class TaxGroupItemPricing < Internal::Types::Model
      field :price, -> { Float }, optional: true, nullable: false
    end
  end
end
