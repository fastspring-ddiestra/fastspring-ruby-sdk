# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetProductsByPthProductsItem < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :parent, -> { String }, optional: true, nullable: false

      field :product_app_reference, -> { String }, optional: true, nullable: false, api_name: "productAppReference"

      field :display, -> { DFS::Types::GetProductsByPthProductsItemDisplay }, optional: true, nullable: false

      field :description, -> { DFS::Types::GetProductsByPthProductsItemDescription }, optional: true, nullable: false

      field :image, -> { String }, optional: true, nullable: false

      field :sku, -> { String }, optional: true, nullable: false

      field :badge, -> { String }, optional: true, nullable: true

      field :rank, -> { Integer }, optional: true, nullable: true

      field :attributes, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false

      field :quantity_discounts, -> { Internal::Types::Hash[String, Float] }, optional: true, nullable: true, api_name: "quantityDiscounts"

      field :visibility, -> { DFS::Types::GetProductsByPthProductsItemVisibility }, optional: true, nullable: false

      field :quotable, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :offers, -> { Internal::Types::Array[DFS::Types::GetProductsByPthProductsItemOffersItem] }, optional: true, nullable: false

      field :fulfillments, -> { DFS::Types::GetProductsByPthProductsItemFulfillments }, optional: true, nullable: false

      field :format, -> { DFS::Types::GetProductsByPthProductsItemFormat }, optional: true, nullable: false

      field :taxcode, -> { String }, optional: true, nullable: false

      field :taxcode_description, -> { String }, optional: true, nullable: false, api_name: "taxcodeDescription"

      field :pricing, -> { DFS::Types::GetProductsByPthProductsItemPricing }, optional: true, nullable: false
    end
  end
end
