# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItem < Internal::Types::Model
      field :notification_type, -> { String }, optional: true, nullable: false, api_name: "notificationType"

      field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :intervals, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem] }, optional: true, nullable: false

      field :first_interval_unit, -> { String }, optional: true, nullable: false, api_name: "firstIntervalUnit"

      field :first_interval_length, -> { Integer }, optional: true, nullable: false, api_name: "firstIntervalLength"

      field :first_interval_count, -> { Integer }, optional: true, nullable: true, api_name: "firstIntervalCount"
    end
  end
end
