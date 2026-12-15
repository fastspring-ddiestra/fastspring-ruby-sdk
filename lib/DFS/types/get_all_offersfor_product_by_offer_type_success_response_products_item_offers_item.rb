# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem < Internal::Types::Model
      field :type, -> { DFS::Types::GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemType }, optional: true, nullable: false

      field :display, -> { DFS::Types::GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItemDisplay }, optional: true, nullable: false

      field :items, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
