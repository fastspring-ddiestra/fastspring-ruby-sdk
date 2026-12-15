# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # The price for the product in different currencies.
      class CreateoneormorenewproductsRequestProductsItemPricingPrice < Internal::Types::Model
        field :usd, -> { Float }, optional: false, nullable: false, api_name: "USD"

        field :eur, -> { Float }, optional: true, nullable: false, api_name: "EUR"
      end
    end
  end
end
