# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Detailed breakdown of the item's pricing.
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetail < Internal::Types::Model
      field :path, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :plans, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItem] }, optional: true, nullable: false
    end
  end
end
