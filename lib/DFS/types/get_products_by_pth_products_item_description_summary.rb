# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # A brief summary of the product.
    class GetProductsByPthProductsItemDescriptionSummary < Internal::Types::Model
      field :en, -> { String }, optional: true, nullable: false
    end
  end
end
