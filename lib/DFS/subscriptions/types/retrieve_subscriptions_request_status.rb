# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      module RetrieveSubscriptionsRequestStatus
        extend DFS::Internal::Types::Enum

        ACTIVE = "active"
        CANCELED = "canceled"
        DEACTIVATED = "deactivated"
        OVERDUE = "overdue"
        TRIAL = "trial"
      end
    end
  end
end
