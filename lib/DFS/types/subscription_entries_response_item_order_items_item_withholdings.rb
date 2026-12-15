# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Withholding details for the item.
    class SubscriptionEntriesResponseItemOrderItemsItemWithholdings < Internal::Types::Model
      field :tax_withholdings, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "taxWithholdings"
    end
  end
end
