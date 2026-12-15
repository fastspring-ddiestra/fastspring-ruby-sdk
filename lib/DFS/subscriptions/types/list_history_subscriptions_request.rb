# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class ListHistorySubscriptionsRequest < Internal::Types::Model
        field :subscription_id, -> { String }, optional: false, nullable: false

        field :scope, -> { DFS::Subscriptions::Types::ListHistorySubscriptionsRequestScope }, optional: true, nullable: false

        field :order, -> { DFS::Subscriptions::Types::ListHistorySubscriptionsRequestOrder }, optional: true, nullable: false
      end
    end
  end
end
