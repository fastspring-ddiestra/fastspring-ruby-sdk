# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Availability period for the pricing.
    class GetProductPriceSuccessResponseProductsItemPricingUsAvailable < Internal::Types::Model
      field :start, -> { String }, optional: true, nullable: false

      field :end_, -> { String }, optional: true, nullable: false, api_name: "end"
    end
  end
end
