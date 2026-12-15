# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Additional attributes of the product.
    class SubscriptionEntriesResponseItemOrderItemsItemAttributes < Internal::Types::Model
      field :color, -> { String }, optional: true, nullable: false

      field :storage, -> { String }, optional: true, nullable: false
    end
  end
end
