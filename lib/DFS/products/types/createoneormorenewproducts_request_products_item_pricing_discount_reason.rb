# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # Reason for the discount in various languages.
      class CreateoneormorenewproductsRequestProductsItemPricingDiscountReason < Internal::Types::Model
        field :en, -> { String }, optional: true, nullable: false
      end
    end
  end
end
