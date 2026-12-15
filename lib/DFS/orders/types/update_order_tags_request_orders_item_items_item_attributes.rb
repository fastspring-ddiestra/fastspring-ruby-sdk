# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Orders
    module Types
      class UpdateOrderTagsRequestOrdersItemItemsItemAttributes < Internal::Types::Model
        field :attribute_key1, -> { String }, optional: true, nullable: false, api_name: "AttributeKey1"

        field :attribute_key2, -> { String }, optional: true, nullable: false, api_name: "AttributeKey2"
      end
    end
  end
end
