# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # One entry per product in the request. Each product is created or updated independently, so a
    # single response can mix created and updated products: check `action` on each entry.
    class CreateOrUpdateProductsResponse < Internal::Types::Model
      field :products, -> { Internal::Types::Array[DFS::Types::CreateOrUpdateProductsResponseProductsItem] }, optional: true, nullable: false
    end
  end
end
