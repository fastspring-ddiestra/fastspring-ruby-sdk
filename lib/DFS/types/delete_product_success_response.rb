# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class DeleteProductSuccessResponse < Internal::Types::Model
      field :products, -> { Internal::Types::Array[DFS::Types::DeleteProductSuccessResponseProductsItem] }, optional: true, nullable: false
    end
  end
end
