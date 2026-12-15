# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpdateOrderTagsError400NotFoundOrdersItemError < Internal::Types::Model
      field :order, -> { String }, optional: true, nullable: false
    end
  end
end
