# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module MultiDiscountTierType
      extend DFS::Internal::Types::Enum

      PERCENT = "percent"
      FLAT = "flat"
    end
  end
end
