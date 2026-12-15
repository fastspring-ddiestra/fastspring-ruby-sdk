# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class DeleteProductErrorResponse400 < Internal::Types::Model
      field :products, -> { Internal::Types::Array[DFS::Types::DeleteProductErrorResponse400ProductsItem] }, optional: true, nullable: false
    end
  end
end
