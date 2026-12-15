# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetProductsByPth < Internal::Types::Model
      field :products, -> { Internal::Types::Array[DFS::Types::GetProductsByPthProductsItem] }, optional: true, nullable: false
    end
  end
end
