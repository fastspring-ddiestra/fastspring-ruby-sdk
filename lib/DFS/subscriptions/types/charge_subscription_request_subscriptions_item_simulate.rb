# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      module ChargeSubscriptionRequestSubscriptionsItemSimulate
        extend DFS::Internal::Types::Enum

        FAILURE = "failure"
        SUCCESS = "success"
      end
    end
  end
end
