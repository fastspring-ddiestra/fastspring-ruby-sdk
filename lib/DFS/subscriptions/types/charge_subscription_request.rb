# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class ChargeSubscriptionRequest < Internal::Types::Model
        field :subscriptions, -> { Internal::Types::Array[DFS::Subscriptions::Types::ChargeSubscriptionRequestSubscriptionsItem] }, optional: false, nullable: false
      end
    end
  end
end
