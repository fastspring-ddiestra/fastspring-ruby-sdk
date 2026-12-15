# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Nested object representing the group data in a Create response.
    class CoTermGroupObject < Internal::Types::Model
      field :co_term_group_id, -> { String }, optional: true, nullable: false, api_name: "coTermGroupId"

      field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

      field :grouping_criteria, -> { Internal::Types::Array[DFS::Types::GroupingCriteria] }, optional: true, nullable: false, api_name: "groupingCriteria"

      field :subscriptions, -> { Internal::Types::Array[DFS::Types::CoTermGroupObjectSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
