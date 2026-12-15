# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class EstimateSubscriptionsRequest < Internal::Types::Model
        field :subscription, -> { String }, optional: false, nullable: false

        field :product, -> { String }, optional: true, nullable: false

        field :quantity, -> { Integer }, optional: true, nullable: false

        field :pricing, -> { DFS::Subscriptions::Types::EstimateSubscriptionsRequestPricing }, optional: true, nullable: false

        field :addons, -> { Internal::Types::Array[DFS::Subscriptions::Types::EstimateSubscriptionsRequestAddonsItem] }, optional: true, nullable: false

        field :prorate, -> { Internal::Types::Boolean }, optional: true, nullable: false

        field :coupons, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      end
    end
  end
end
