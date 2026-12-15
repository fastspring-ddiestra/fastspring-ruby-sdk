# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetProductsOffersErrorResponse400ProductsItemError < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false
    end
  end
end
