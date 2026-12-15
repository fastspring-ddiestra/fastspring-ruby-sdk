# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemNotificationsItemIntervalsItem < Internal::Types::Model
      field :interval_unit, -> { String }, optional: true, nullable: false, api_name: "intervalUnit"

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

      field :interval_count, -> { Integer }, optional: true, nullable: true, api_name: "intervalCount"
    end
  end
end
