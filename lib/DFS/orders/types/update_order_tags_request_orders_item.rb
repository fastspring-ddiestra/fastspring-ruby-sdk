# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Orders
    module Types
      class UpdateOrderTagsRequestOrdersItem < Internal::Types::Model
        field :order, -> { String }, optional: false, nullable: false

        field :tags, -> { DFS::Orders::Types::UpdateOrderTagsRequestOrdersItemTags }, optional: true, nullable: false

        field :items, -> { Internal::Types::Array[DFS::Orders::Types::UpdateOrderTagsRequestOrdersItemItemsItem] }, optional: true, nullable: false
      end
    end
  end
end
