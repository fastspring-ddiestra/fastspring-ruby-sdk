# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetProductsOffersErrorResponse400 < Internal::Types::Model
      field :products, -> { Internal::Types::Array[DFS::Types::GetProductsOffersErrorResponse400ProductsItem] }, optional: true, nullable: false
    end
  end
end
