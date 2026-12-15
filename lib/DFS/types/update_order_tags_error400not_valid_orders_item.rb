# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpdateOrderTagsError400NotValidOrdersItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :order, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::UpdateOrderTagsError400NotValidOrdersItemError }, optional: true, nullable: false
    end
  end
end
