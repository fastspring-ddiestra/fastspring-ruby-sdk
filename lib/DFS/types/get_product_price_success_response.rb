# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetProductPriceSuccessResponse < Internal::Types::Model
      field :page, -> { Integer }, optional: true, nullable: false

      field :limit, -> { Integer }, optional: true, nullable: false

      field :products, -> { Internal::Types::Array[DFS::Types::GetProductPriceSuccessResponseProductsItem] }, optional: true, nullable: false
    end
  end
end
