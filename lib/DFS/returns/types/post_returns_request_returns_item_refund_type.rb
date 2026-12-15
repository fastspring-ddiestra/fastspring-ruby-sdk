# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Returns
    module Types
      module PostReturnsRequestReturnsItemRefundType
        extend DFS::Internal::Types::Enum

        FULL = "FULL"
        PARTIAL = "PARTIAL"
      end
    end
  end
end
