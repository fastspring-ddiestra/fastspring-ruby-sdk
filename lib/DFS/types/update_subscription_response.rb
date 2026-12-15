# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Comprehensive schema for the response returned by the "Update a Subscription" endpoint.
    class UpdateSubscriptionResponse < Internal::Types::Model
      field :subscriptions, -> { Internal::Types::Array[DFS::Types::UpdateSubscriptionResponseSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
