# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Orders
    module Types
      class UpdateOrderTagsRequestOrdersItemItemsItem < Internal::Types::Model
        field :product, -> { String }, optional: true, nullable: false

        field :attributes, -> { DFS::Orders::Types::UpdateOrderTagsRequestOrdersItemItemsItemAttributes }, optional: true, nullable: false
      end
    end
  end
end
