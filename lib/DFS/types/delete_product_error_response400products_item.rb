# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class DeleteProductErrorResponse400ProductsItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::DeleteProductErrorResponse400ProductsItemError }, optional: true, nullable: false
    end
  end
end
