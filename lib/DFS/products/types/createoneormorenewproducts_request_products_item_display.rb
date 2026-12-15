# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # Display information for the product in different languages.
      class CreateoneormorenewproductsRequestProductsItemDisplay < Internal::Types::Model
        field :en, -> { String }, optional: true, nullable: false
      end
    end
  end
end
