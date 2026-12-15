# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing details for the next billing period.
    class UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriod < Internal::Types::Model
      field :amount, -> { Float }, optional: true, nullable: false

      field :period, -> { DFS::Types::UpdateSubscriptionResponseSubscriptionsItemProrationNextPricePerPeriodPeriod }, optional: true, nullable: false
    end
  end
end
