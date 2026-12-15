# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Description details for the product.
    class GetProductsByPthProductsItemDescription < Internal::Types::Model
      field :summary, -> { DFS::Types::GetProductsByPthProductsItemDescriptionSummary }, optional: true, nullable: false

      field :action, -> { DFS::Types::GetProductsByPthProductsItemDescriptionAction }, optional: true, nullable: false

      field :full, -> { DFS::Types::GetProductsByPthProductsItemDescriptionFull }, optional: true, nullable: false
    end
  end
end
