# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response schema for errors that occur during subscription cancellation.
    class SubscriptionCancelErrorResponse < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::SubscriptionCancelErrorResponseError }, optional: true, nullable: false
    end
  end
end
