# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # Additional custom attributes for the product, represented as key-value pairs.
      class CreateoneormorenewproductsRequestProductsItemAttributes < Internal::Types::Model
        field :color, -> { String }, optional: true, nullable: false

        field :storage, -> { String }, optional: true, nullable: false
      end
    end
  end
end
