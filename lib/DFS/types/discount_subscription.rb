# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Discount applied to the subscription.
    class DiscountSubscription < Internal::Types::Model
      field :type, -> { DFS::Types::DiscountSubscriptionType }, optional: true, nullable: false

      field :amount, -> { Float }, optional: true, nullable: false

      field :percentage, -> { Float }, optional: true, nullable: false

      field :duration, -> { String }, optional: true, nullable: false
    end
  end
end
