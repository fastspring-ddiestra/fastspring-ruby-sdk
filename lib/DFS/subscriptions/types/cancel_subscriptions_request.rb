# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class CancelSubscriptionsRequest < Internal::Types::Model
        field :subscription_id, -> { String }, optional: false, nullable: false

        field :billing_period, -> { Integer }, optional: true, nullable: false, api_name: "billingPeriod"
      end
    end
  end
end
