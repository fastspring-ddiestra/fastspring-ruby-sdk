# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # A single discount tier within a multi-tier configuration.
    class MultiDiscountTier < Internal::Types::Model
      field :type, -> { DFS::Types::MultiDiscountTierType }, optional: true, nullable: false

      field :percent, -> { Float }, optional: true, nullable: false

      field :amount, -> { DFS::Types::MultiDiscountTierAmount }, optional: true, nullable: false

      field :products, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :discount_period_count, -> { Integer }, optional: true, nullable: false, api_name: "discountPeriodCount"

      field :apply_discount_immediately, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "applyDiscountImmediately"
    end
  end
end
