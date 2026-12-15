# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Returns
    module Types
      class PostReturnsRequestReturnsItemItemsItem < Internal::Types::Model
        field :product, -> { String }, optional: false, nullable: false

        field :amount, -> { Float }, optional: true, nullable: false
      end
    end
  end
end
