# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemPricingInterval
      extend DFS::Internal::Types::Enum

      WEEK = "week"
      MONTH = "month"
      YEAR = "year"
    end
  end
end
