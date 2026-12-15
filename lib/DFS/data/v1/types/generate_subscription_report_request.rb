# frozen_string_literal: true

module DFS
  module Data
    module V1
      module Types
        class GenerateSubscriptionReportRequest < Internal::Types::Model
          field :filter, -> { DFS::Data::V1::Types::GenerateSubscriptionReportRequestFilter }, optional: false, nullable: false

          field :report_columns, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "reportColumns"

          field :group_by, -> { Internal::Types::Array[String] }, optional: false, nullable: false, api_name: "groupBy"

          field :page_count, -> { Integer }, optional: true, nullable: false, api_name: "pageCount"

          field :page_number, -> { Integer }, optional: true, nullable: false, api_name: "pageNumber"

          field :async, -> { Internal::Types::Boolean }, optional: true, nullable: false

          field :notification_emails, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "notificationEmails"
        end
      end
    end
  end
end
