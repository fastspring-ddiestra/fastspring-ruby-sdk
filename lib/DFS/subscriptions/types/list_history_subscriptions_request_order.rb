# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      module ListHistorySubscriptionsRequestOrder
        extend DFS::Internal::Types::Enum

        INCREASING = "increasing"
        DECREASING = "decreasing"
      end
    end
  end
end
