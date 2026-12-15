# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # Post-order instructions for the fulfillment, in different languages.
      class CreateoneormorenewproductsRequestProductsItemFulfillmentInstructions < Internal::Types::Model
        field :en, -> { String }, optional: true, nullable: false

        field :es, -> { String }, optional: true, nullable: false
      end
    end
  end
end
