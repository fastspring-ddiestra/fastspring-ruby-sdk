# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetProductsByPthProductsItemOffersItem < Internal::Types::Model
      field :type, -> { DFS::Types::GetProductsByPthProductsItemOffersItemType }, optional: true, nullable: false

      field :display, -> { DFS::Types::GetProductsByPthProductsItemOffersItemDisplay }, optional: true, nullable: false

      field :items, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
