# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      class ChargeSubscriptionRequestSubscriptionsItem < Internal::Types::Model
        field :subscription, -> { String }, optional: false, nullable: false

        field :simulate, -> { DFS::Subscriptions::Types::ChargeSubscriptionRequestSubscriptionsItemSimulate }, optional: true, nullable: false

        field :reason_code, -> { String }, optional: true, nullable: false, api_name: "reasonCode"
      end
    end
  end
end
