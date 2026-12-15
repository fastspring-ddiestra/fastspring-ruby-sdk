# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemFormat
      extend DFS::Internal::Types::Enum

      DIGITAL = "digital"
      PHYSICAL = "physical"
      DIGITAL_AND_PHYSICAL = "digital-and-physical"
    end
  end
end
