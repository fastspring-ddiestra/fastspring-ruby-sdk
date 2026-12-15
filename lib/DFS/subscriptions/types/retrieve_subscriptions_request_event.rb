# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      module RetrieveSubscriptionsRequestEvent
        extend DFS::Internal::Types::Enum

        CANCELED = "canceled"
        CHARGED = "charged"
        CREATED = "created"
        DEACTIVATED = "deactivated"
        TRIALENDED = "trialended"
        TRIALSTARTED = "trialstarted"
      end
    end
  end
end
