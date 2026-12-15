# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the error that occurred.
    class PauseSubscriptionErrorResponseError < Internal::Types::Model
      field :subscriptions_pause, -> { String }, optional: true, nullable: false, api_name: "subscriptions.pause"
    end
  end
end
