# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemPricingQuantityBehavior
      extend DFS::Internal::Types::Enum

      ALLOW = "allow"
      LOCK = "lock"
      HIDE = "hide"
    end
  end
end
