# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllProductPriceSuccessResponse < Internal::Types::Model
      field :page, -> { Integer }, optional: true, nullable: false

      field :limit, -> { Integer }, optional: true, nullable: false

      field :next_page, -> { Integer }, optional: true, nullable: false, api_name: "nextPage"

      field :products, -> { Internal::Types::Array[DFS::Types::GetAllProductPriceSuccessResponseProductsItem] }, optional: true, nullable: false
    end
  end
end
