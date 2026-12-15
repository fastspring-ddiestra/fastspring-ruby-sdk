# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Pricing details for the previous billing period.
    class UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriod < Internal::Types::Model
      field :amount, -> { Float }, optional: true, nullable: false

      field :period, -> { DFS::Types::UpdateSubscriptionResponseSubscriptionsItemProrationPreviousPricePerPeriodPeriod }, optional: true, nullable: false
    end
  end
end
