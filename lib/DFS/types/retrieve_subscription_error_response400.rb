# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Schema for an error response when a subscription-related action fails.
    class RetrieveSubscriptionErrorResponse400 < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :subscription, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::RetrieveSubscriptionErrorResponse400Error }, optional: true, nullable: false

      field :subscriptions, -> { Internal::Types::Array[DFS::Types::RetrieveSubscriptionErrorResponse400SubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
