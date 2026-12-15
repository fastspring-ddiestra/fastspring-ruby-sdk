# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Products
    module Offers
      module Types
        class CreateorupdateProductOffersRequestProductsItem < Internal::Types::Model
          field :product, -> { String }, optional: true, nullable: false

          field :offers, -> { Internal::Types::Array[DFS::Products::Offers::Types::CreateorupdateProductOffersRequestProductsItemOffersItem] }, optional: true, nullable: false
        end
      end
    end
  end
end
