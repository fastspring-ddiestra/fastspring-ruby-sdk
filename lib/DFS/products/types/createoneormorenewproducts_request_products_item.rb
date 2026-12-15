# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      class CreateoneormorenewproductsRequestProductsItem < Internal::Types::Model
        field :product, -> { String }, optional: false, nullable: false

        field :display, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemDisplay }, optional: false, nullable: false

        field :pricing, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemPricing }, optional: false, nullable: false

        field :badge, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemBadge }, optional: true, nullable: false

        field :rank, -> { Integer }, optional: true, nullable: false

        field :description, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemDescription }, optional: true, nullable: false

        field :fulfillment, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemFulfillment }, optional: true, nullable: false

        field :image, -> { String }, optional: true, nullable: false

        field :format, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemFormat }, optional: true, nullable: false

        field :sku, -> { String }, optional: true, nullable: false

        field :attributes, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemAttributes }, optional: true, nullable: false
      end
    end
  end
end
