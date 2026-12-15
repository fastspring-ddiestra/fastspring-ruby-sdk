# frozen_string_literal: true

module DFS
  module Orders
    module Types
      class UpdateOrderTagsRequest < Internal::Types::Model
        field :orders, -> { Internal::Types::Array[DFS::Orders::Types::UpdateOrderTagsRequestOrdersItem] }, optional: false, nullable: false
      end
    end
  end
end
