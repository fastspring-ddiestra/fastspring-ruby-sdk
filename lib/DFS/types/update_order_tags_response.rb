# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpdateOrderTagsResponse < Internal::Types::Model
      field :orders, -> { Internal::Types::Array[DFS::Types::UpdateOrderTagsResponseOrdersItem] }, optional: true, nullable: false
    end
  end
end
