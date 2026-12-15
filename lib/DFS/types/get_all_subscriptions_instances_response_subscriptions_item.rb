# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllSubscriptionsInstancesResponseSubscriptionsItem < Internal::Types::Model
      extend DFS::Internal::Types::Union

      member -> { String }

      member -> { DFS::Types::GetASubscriptionResponse }
    end
  end
end
