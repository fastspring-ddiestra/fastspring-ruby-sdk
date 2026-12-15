# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllProductPriceSuccessResponseProductsItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :pricing, -> { DFS::Types::GetAllProductPriceSuccessResponseProductsItemPricing }, optional: true, nullable: false
    end
  end
end
