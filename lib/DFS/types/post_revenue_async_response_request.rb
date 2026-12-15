# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostRevenueAsyncResponseRequest < Internal::Types::Model
      field :filter, -> { DFS::Types::PostRevenueAsyncResponseRequestFilter }, optional: true, nullable: false

      field :report_columns, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "reportColumns"

      field :group_by, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "groupBy"

      field :page_count, -> { Integer }, optional: true, nullable: false, api_name: "pageCount"

      field :page_number, -> { Integer }, optional: true, nullable: false, api_name: "pageNumber"

      field :async, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :notification_emails, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "notificationEmails"
    end
  end
end
