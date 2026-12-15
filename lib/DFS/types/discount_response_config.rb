# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class DiscountResponseConfig < Internal::Types::Model
      field :type, -> { DFS::Types::DiscountConfigType }, optional: true, nullable: false

      field :percent, -> { Float }, optional: true, nullable: false

      field :amount, -> { DFS::Types::DiscountConfigAmount }, optional: true, nullable: false

      field :has_multiple_discounts, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "hasMultipleDiscounts"

      field :discounts, -> { Internal::Types::Array[DFS::Types::MultiDiscountTier] }, optional: true, nullable: false
    end
  end
end
