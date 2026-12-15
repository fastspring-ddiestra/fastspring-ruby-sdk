# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Discount applied for buying 5 items.
    class DiscountAppliedToProduct < Internal::Types::Model
      field :discount_percent, -> { Float }, optional: true, nullable: false, api_name: "discountPercent"

      field :discount_value, -> { Float }, optional: true, nullable: false, api_name: "discountValue"

      field :discount_value_display, -> { String }, optional: true, nullable: false, api_name: "discountValueDisplay"

      field :unit_price, -> { Float }, optional: true, nullable: false, api_name: "unitPrice"

      field :unit_price_display, -> { String }, optional: true, nullable: false, api_name: "unitPriceDisplay"
    end
  end
end
