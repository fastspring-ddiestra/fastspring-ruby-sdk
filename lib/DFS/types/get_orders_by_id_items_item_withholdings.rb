# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details on withholdings applicable to the item.
    class GetOrdersByIDItemsItemWithholdings < Internal::Types::Model
      field :tax_withholdings, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "taxWithholdings"
    end
  end
end
