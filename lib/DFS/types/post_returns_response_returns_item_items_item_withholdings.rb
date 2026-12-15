# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Withholdings applied to the item.
    class PostReturnsResponseReturnsItemItemsItemWithholdings < Internal::Types::Model
      field :tax_withholdings, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "taxWithholdings"
    end
  end
end
