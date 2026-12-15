# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Snapshot of an add-on product.
    class AddonSnapshot < Internal::Types::Model
      field :display, -> { String }, optional: true, nullable: false

      field :product, -> { String }, optional: true, nullable: false

      field :price_display, -> { String }, optional: true, nullable: false, api_name: "priceDisplay"

      field :prorated_item_charge_display, -> { String }, optional: true, nullable: false, api_name: "proratedItemChargeDisplay"
    end
  end
end
