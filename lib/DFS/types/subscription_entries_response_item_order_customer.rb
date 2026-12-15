# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Customer details associated with the order.
    class SubscriptionEntriesResponseItemOrderCustomer < Internal::Types::Model
      field :first, -> { String }, optional: true, nullable: false

      field :last, -> { String }, optional: true, nullable: false

      field :email, -> { String }, optional: true, nullable: false

      field :company, -> { String }, optional: true, nullable: true

      field :phone, -> { String }, optional: true, nullable: false

      field :subscribed, -> { Internal::Types::Boolean }, optional: true, nullable: false
    end
  end
end
