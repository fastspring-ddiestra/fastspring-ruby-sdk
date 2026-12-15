# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response schema for successfully canceling a subscription.
    class CancelSubscriptionResponse < Internal::Types::Model
      field :subscriptions, -> { Internal::Types::Array[DFS::Types::CancelSubscriptionResponseSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
