# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Data
    module V1
      module Types
        # Filtering criteria for the subscription report, including date ranges, product filters, country codes, and
        # segments.
        class GenerateSubscriptionReportRequestFilter < Internal::Types::Model
          field :start_date, -> { String }, optional: false, nullable: false, api_name: "startDate"

          field :end_date, -> { String }, optional: false, nullable: false, api_name: "endDate"

          field :sync_date, -> { String }, optional: true, nullable: false, api_name: "syncDate"

          field :country_iso, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "countryISO"

          field :product_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "productNames"

          field :product_paths, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "productPaths"

          field :segments, -> { Internal::Types::Array[String] }, optional: true, nullable: false
        end
      end
    end
  end
end
