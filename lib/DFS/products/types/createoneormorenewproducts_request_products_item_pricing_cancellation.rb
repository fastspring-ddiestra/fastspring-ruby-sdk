# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # Cancellation details for the product pricing.
      class CreateoneormorenewproductsRequestProductsItemPricingCancellation < Internal::Types::Model
        field :interval, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricingCancellationInterval }, optional: true, nullable: false

        field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"
      end
    end
  end
end
