# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      module ListSubscriptionsRequestScope
        extend DFS::Internal::Types::Enum

        ALL = "all"
        LIVE = "live"
        TEST = "test"
      end
    end
  end
end
