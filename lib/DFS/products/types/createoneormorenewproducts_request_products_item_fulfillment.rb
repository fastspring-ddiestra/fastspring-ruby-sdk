# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      class CreateoneormorenewproductsRequestProductsItemFulfillment < Internal::Types::Model
        field :instructions, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions }, optional: true, nullable: false
      end
    end
  end
end
