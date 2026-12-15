# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      class CreateoneormorenewproductsRequestProductsItemPricingQuantityDiscountsValue < Internal::Types::Model
        extend DFS::Internal::Types::Union

        member -> { Float }

        member -> { Internal::Types::Hash[String, Float] }
      end
    end
  end
end
