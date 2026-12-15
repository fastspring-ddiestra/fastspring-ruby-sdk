# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Orders
    module Types
      class UpdateOrderTagsRequestOrdersItemTags < Internal::Types::Model
        field :tag_key1, -> { String }, optional: true, nullable: false, api_name: "TagKey1"

        field :tag_key2, -> { String }, optional: true, nullable: false, api_name: "TagKey2"
      end
    end
  end
end
