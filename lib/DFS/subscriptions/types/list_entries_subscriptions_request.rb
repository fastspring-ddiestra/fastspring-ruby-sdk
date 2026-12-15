# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class ListEntriesSubscriptionsRequest < Internal::Types::Model
        field :subscription_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
