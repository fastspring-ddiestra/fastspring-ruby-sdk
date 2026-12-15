# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemPricingCancellationInterval
      extend DFS::Internal::Types::Enum

      DAY = "day"
      WEEK = "week"
      MONTH = "month"
    end
  end
end
