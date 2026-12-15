# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class UpdateSubscriptionResponseSubscriptionsItem < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :prorated, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :proration, -> { DFS::Types::UpdateSubscriptionResponseSubscriptionsItemProration }, optional: true, nullable: false
    end
  end
end
