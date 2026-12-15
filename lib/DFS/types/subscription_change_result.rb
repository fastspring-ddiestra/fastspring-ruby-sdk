# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Polymorphic result. Contains 'status' for execution, or full plan details for preview.
    class SubscriptionChangeResult < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :status, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::SubscriptionChangeResultError }, optional: true, nullable: false

      field :current_plan, -> { DFS::Types::PlanSnapshot }, optional: true, nullable: false, api_name: "currentPlan"

      field :proposed_plan, -> { DFS::Types::PlanSnapshot }, optional: true, nullable: false, api_name: "proposedPlan"

      field :amount_due, -> { DFS::Types::AmountDue }, optional: true, nullable: false, api_name: "amountDue"

      field :discount_totals, -> { DFS::Types::DiscountTotals }, optional: true, nullable: false, api_name: "discountTotals"
    end
  end
end
