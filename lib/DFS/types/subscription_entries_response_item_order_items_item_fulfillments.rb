# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Fulfillment details for the item.
    class SubscriptionEntriesResponseItemOrderItemsItemFulfillments < Internal::Types::Model
      field :instructions, -> { String }, optional: true, nullable: false
    end
  end
end
