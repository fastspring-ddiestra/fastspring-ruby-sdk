# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class SubscriptionEntriesResponseItem < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :begin_entry_date, -> { String }, optional: true, nullable: false, api_name: "beginEntryDate"

      field :begin_period_date, -> { String }, optional: true, nullable: false, api_name: "beginPeriodDate"

      field :end_period_date, -> { String }, optional: true, nullable: false, api_name: "endPeriodDate"

      field :order, -> { DFS::Types::SubscriptionEntriesResponseItemOrder }, optional: true, nullable: false
    end
  end
end
