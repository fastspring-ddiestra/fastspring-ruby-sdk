# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response returned after deleting a co-term group.
    class CoTermDeleteResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :subscriptions, -> { Internal::Types::Array[DFS::Types::CoTermDeleteResponseSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
