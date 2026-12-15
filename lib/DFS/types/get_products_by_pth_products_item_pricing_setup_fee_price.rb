# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # The price of the setup fee in different currencies.
    class GetProductsByPthProductsItemPricingSetupFeePrice < Internal::Types::Model
      field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
    end
  end
end
