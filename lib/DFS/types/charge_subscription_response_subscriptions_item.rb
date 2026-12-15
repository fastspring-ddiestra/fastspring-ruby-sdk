# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ChargeSubscriptionResponseSubscriptionsItem < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { DFS::Types::ChargeSubscriptionResponseSubscriptionsItemResult }, optional: true, nullable: false

      field :error, -> { DFS::Types::ChargeSubscriptionResponseSubscriptionsItemError }, optional: true, nullable: false
    end
  end
end
