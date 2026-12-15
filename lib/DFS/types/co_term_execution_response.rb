# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response returned after executing a co-term estimation.
    class CoTermExecutionResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :co_term_group_id, -> { String }, optional: true, nullable: false, api_name: "coTermGroupId"

      field :order, -> { String }, optional: true, nullable: false

      field :prorated, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :timezone, -> { String }, optional: true, nullable: false

      field :period_start_date, -> { Integer }, optional: true, nullable: false, api_name: "periodStartDate"

      field :period_start_date_display, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplay"

      field :period_start_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodStartDateDisplayISO8601"

      field :period_end_date, -> { Integer }, optional: true, nullable: false, api_name: "periodEndDate"

      field :period_end_date_display, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplay"

      field :period_end_date_display_iso8601, -> { String }, optional: true, nullable: false, api_name: "periodEndDateDisplayISO8601"

      field :subscriptions, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
