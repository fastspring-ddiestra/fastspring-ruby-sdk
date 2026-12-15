# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # A full detailed description of the product, often used for more in-depth product information.
      class CreateoneormorenewproductsRequestProductsItemDescriptionFull < Internal::Types::Model
        field :en, -> { String }, optional: true, nullable: false
      end
    end
  end
end
