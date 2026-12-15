# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpdateOrderTagsError400NotValidOrdersItemError < Internal::Types::Model
      field :items_product_path, -> { String }, optional: true, nullable: false, api_name: "items.product-path"
    end
  end
end
