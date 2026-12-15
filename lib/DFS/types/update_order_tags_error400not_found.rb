# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpdateOrderTagsError400NotFound < Internal::Types::Model
      field :orders, -> { Internal::Types::Array[DFS::Types::UpdateOrderTagsError400NotFoundOrdersItem] }, optional: true, nullable: false
    end
  end
end
