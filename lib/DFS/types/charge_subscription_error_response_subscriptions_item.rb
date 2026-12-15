# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ChargeSubscriptionErrorResponseSubscriptionsItem < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::ChargeSubscriptionErrorResponseSubscriptionsItemError }, optional: true, nullable: false
    end
  end
end
