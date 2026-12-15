# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Driver information for cross-sell or upsell features.
    class GetOrdersByIDItemsItemDriver < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: false

      field :path, -> { String }, optional: true, nullable: false
    end
  end
end
