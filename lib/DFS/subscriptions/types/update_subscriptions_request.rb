# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class UpdateSubscriptionsRequest < Internal::Types::Model
        field :subscriptions, -> { Internal::Types::Array[DFS::Subscriptions::Types::UpdateSubscriptionsRequestSubscriptionsItem] }, optional: false, nullable: false
      end
    end
  end
end
