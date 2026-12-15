# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      class CreateoneormorenewproductsRequestProductsItemDescription < Internal::Types::Model
        field :summary, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemDescriptionSummary }, optional: true, nullable: false

        field :action, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemDescriptionAction }, optional: true, nullable: false

        field :full, -> { DFS::Products::Types::CreateoneormorenewproductsRequestProductsItemDescriptionFull }, optional: true, nullable: false
      end
    end
  end
end
