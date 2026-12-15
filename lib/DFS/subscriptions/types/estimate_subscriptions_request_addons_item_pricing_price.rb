# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      # Per-currency price map for the add-on.
      class EstimateSubscriptionsRequestAddonsItemPricingPrice < Internal::Types::Model
        field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"

        field :eur, -> { Float }, optional: true, nullable: false, api_name: "EUR"
      end
    end
  end
end
