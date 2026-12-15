# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error response when a subscription history cannot be retrieved.
    class SubscriptionHistoryErrorResponse < Internal::Types::Model
      field :subscriptions, -> { Internal::Types::Array[DFS::Types::SubscriptionHistoryErrorResponseSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
