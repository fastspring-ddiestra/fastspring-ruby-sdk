# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module GetProductsByPthProductsItemVisibility
      extend DFS::Internal::Types::Enum

      PRIVATE = "private"
      PUBLIC = "public"
    end
  end
end
