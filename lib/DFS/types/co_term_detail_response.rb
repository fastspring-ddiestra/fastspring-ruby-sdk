# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Flattened response structure used when retrieving group details via GET.
    class CoTermDetailResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :co_term_group_id, -> { String }, optional: true, nullable: false, api_name: "coTermGroupId"

      field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

      field :account, -> { String }, optional: true, nullable: false

      field :initial_order, -> { String }, optional: true, nullable: false, api_name: "initialOrder"

      field :next_period_date, -> { Integer }, optional: true, nullable: false, api_name: "nextPeriodDate"

      field :next_period_date_display, -> { String }, optional: true, nullable: false, api_name: "nextPeriodDateDisplay"

      field :next_period_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "nextPeriodDateDisplayISO8601"

      field :grouping_criteria, -> { DFS::Types::GroupingCriteria }, optional: true, nullable: false, api_name: "groupingCriteria"

      field :subscriptions, -> { Internal::Types::Array[DFS::Types::SubscriptionDetail] }, optional: true, nullable: false
    end
  end
end
