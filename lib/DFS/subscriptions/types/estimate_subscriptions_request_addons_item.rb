# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      class EstimateSubscriptionsRequestAddonsItem < Internal::Types::Model
        field :product, -> { String }, optional: true, nullable: false

        field :quantity, -> { Integer }, optional: true, nullable: false

        field :pricing, -> { DFS::Subscriptions::Types::EstimateSubscriptionsRequestAddonsItemPricing }, optional: true, nullable: false
      end
    end
  end
end
