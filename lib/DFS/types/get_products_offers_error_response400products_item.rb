# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetProductsOffersErrorResponse400ProductsItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::GetProductsOffersErrorResponse400ProductsItemError }, optional: true, nullable: false
    end
  end
end
