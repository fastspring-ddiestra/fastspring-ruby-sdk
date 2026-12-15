# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class RetrieveSubscriptionErrorResponse400SubscriptionsItem < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :subscription, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::RetrieveSubscriptionErrorResponse400SubscriptionsItemError }, optional: true, nullable: false
    end
  end
end
