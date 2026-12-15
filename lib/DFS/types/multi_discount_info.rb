# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class MultiDiscountInfo < Internal::Types::Model
      field :has_multiple_discounts, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "hasMultipleDiscounts"

      field :discounts, -> { Internal::Types::Array[DFS::Types::MultiDiscountTier] }, optional: true, nullable: false
    end
  end
end
