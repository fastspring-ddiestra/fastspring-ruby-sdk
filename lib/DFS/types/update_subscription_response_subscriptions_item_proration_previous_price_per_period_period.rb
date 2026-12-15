# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # The period details for the price.
    class UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod < Internal::Types::Model
      field :count, -> { Integer }, optional: true, nullable: false

      field :unit, -> { String }, optional: true, nullable: false
    end
  end
end
