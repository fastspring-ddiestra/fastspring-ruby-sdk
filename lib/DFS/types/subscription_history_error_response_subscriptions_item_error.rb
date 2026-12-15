# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the error encountered.
    class SubscriptionHistoryErrorResponseSubscriptionsItemError < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false
    end
  end
end
