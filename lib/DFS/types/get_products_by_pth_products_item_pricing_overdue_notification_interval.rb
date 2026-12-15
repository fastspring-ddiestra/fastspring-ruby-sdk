# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemPricingOverdueNotificationInterval
      extend DFS::Internal::Types::Enum

      DAY = "day"
      WEEK = "week"
      MONTH = "month"
      YEAR = "year"
    end
  end
end
