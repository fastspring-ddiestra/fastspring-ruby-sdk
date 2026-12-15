# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      # Base price for the subscription in various currencies.
      class UpdateSubscriptionsRequestSubscriptionsItemPricingPrice < Internal::Types::Model
        field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
      end
    end
  end
end
