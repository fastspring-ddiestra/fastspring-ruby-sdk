# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      # Price for the add-on in various currencies.
      class UpdateSubscriptionsRequestSubscriptionsItemAddonsItemPricingPrice < Internal::Types::Model
        field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"
      end
    end
  end
end
