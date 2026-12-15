# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllOffersforProductByOfferTypeSuccessResponseProductsItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :offers, -> { Internal::Types::Array[DFS::Types::GetAllOffersforProductByOfferTypeSuccessResponseProductsItemOffersItem] }, optional: true, nullable: false
    end
  end
end
