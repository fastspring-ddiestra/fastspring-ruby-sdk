# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllOffersforProductByOfferTypeSuccessResponse < Internal::Types::Model
      field :products, -> { Internal::Types::Array[DFS::Types::GetAllOffersforProductByOfferTypeSuccessResponseProductsItem] }, optional: true, nullable: false
    end
  end
end
