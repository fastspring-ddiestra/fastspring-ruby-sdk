# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the error that occurred during the cancellation attempt.
    class SubscriptionCancelErrorResponseError < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false
    end
  end
end
