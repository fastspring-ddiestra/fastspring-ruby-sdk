# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the regular billing period.
    class UpdateSubscriptionResponseSubscriptionsItemProrationRegularPeriod < Internal::Types::Model
      field :unit, -> { String }, optional: true, nullable: false

      field :unit_count, -> { Integer }, optional: true, nullable: false, api_name: "unitCount"
    end
  end
end
