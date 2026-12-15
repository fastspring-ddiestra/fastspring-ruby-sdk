# frozen_string_literal: true

module DFS
  module Products
    module Offers
      module Types
        class CreateorupdateProductOffersRequest < Internal::Types::Model
          field :product_path, -> { String }, optional: false, nullable: false

          field :products, -> { Internal::Types::Array[DFS::Products::Offers::Types::CreateorupdateProductOffersRequestProductsItem] }, optional: true, nullable: false
        end
      end
    end
  end
end
