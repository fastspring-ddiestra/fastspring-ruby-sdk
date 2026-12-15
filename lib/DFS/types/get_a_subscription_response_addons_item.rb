# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetASubscriptionResponseAddonsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :sku, -> { String }, optional: true, nullable: false

      field :display, -> { String }, optional: true, nullable: false

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :price, -> { Float }, optional: true, nullable: false

      field :price_display, -> { String }, optional: true, nullable: false, api_name: "priceDisplay"
    end
  end
end
