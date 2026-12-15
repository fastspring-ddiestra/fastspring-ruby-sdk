# frozen_string_literal: true

module DFS
  module Products
    module Types
      class CreateoneormorenewproductsRequest < Internal::Types::Model
        field :products, -> { Internal::Types::Array[DFS::Products::Types::CreateoneormorenewproductsRequestProductsItem] }, optional: false, nullable: false
      end
    end
  end
end
