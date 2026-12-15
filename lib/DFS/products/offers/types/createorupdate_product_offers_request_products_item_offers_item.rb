# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Products
    module Offers
      module Types
        class CreateorupdateProductOffersRequestProductsItemOffersItem < Internal::Types::Model
          field :type, -> { DFS::Products::Offers::Types::CreateorupdateProductOffersRequestProductsItemOffersItemType }, optional: true, nullable: false

          field :display, -> { DFS::Products::Offers::Types::CreateorupdateProductOffersRequestProductsItemOffersItemDisplay }, optional: true, nullable: false

          field :items, -> { Internal::Types::Array[String] }, optional: true, nullable: false
        end
      end
    end
  end
end
