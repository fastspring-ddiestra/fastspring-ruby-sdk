# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response schema for the charge request as a whole. Note this schema covers both per-subscription successes and
    # per-subscription payment failures (e.g., insufficient funds, soft decline) — those failures no longer trigger a
    # `400` and instead appear here with `result: error`. Only requests that FastSpring rejects outright (hard decline
    # blocking retry, or max retries exceeded) return a `400` with `ChargeSubscriptionErrorResponse` instead.
    class ChargeSubscriptionResponse < Internal::Types::Model
      field :subscriptions, -> { Internal::Types::Array[DFS::Types::ChargeSubscriptionResponseSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
