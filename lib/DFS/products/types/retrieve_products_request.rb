# frozen_string_literal: true

module DFS
  module Products
    module Types
      class RetrieveProductsRequest < Internal::Types::Model
        field :product_path, -> { String }, optional: false, nullable: false
      end
    end
  end
end
