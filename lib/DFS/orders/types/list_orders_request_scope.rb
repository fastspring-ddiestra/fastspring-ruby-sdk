# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Orders
    module Types
      module ListOrdersRequestScope
        extend DFS::Internal::Types::Enum

        ALL = "all"
        LIVE = "live"
        TEST = "test"
      end
    end
  end
end
