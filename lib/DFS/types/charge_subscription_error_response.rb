# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error response schema returned when a subscription is rejected outright and cannot be charged. This is now limited
    # to two cases: a hard decline on the last rebill attempt with no payment method update since, or a subscription
    # that has exceeded its max retry limit. Routine payment failures (insufficient funds, soft decline, etc.) no longer
    # return this response — see `ChargeSubscriptionResponse` (200) instead.
    class ChargeSubscriptionErrorResponse < Internal::Types::Model
      field :subscriptions, -> { Internal::Types::Array[DFS::Types::ChargeSubscriptionErrorResponseSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
