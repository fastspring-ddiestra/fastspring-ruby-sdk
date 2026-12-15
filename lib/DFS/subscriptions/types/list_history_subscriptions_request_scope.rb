# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      module ListHistorySubscriptionsRequestScope
        extend DFS::Internal::Types::Enum

        BASE_PLAN = "base_plan"
        ADD_ON = "add_on"
      end
    end
  end
end
