# frozen_string_literal: true

require_relative "../../../../DFS"

module DFS
  module Data
    module V1
      module Types
        class GenerateRevenueReportRequestFilter < Internal::Types::Model
          field :start_date, -> { String }, optional: false, nullable: false, api_name: "startDate"

          field :end_date, -> { String }, optional: false, nullable: false, api_name: "endDate"

          field :country_iso, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "countryISO"

          field :product_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "productNames"

          field :product_paths, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "productPaths"

          field :segments, -> { Internal::Types::Array[String] }, optional: true, nullable: false

          field :sync_date, -> { String }, optional: true, nullable: false, api_name: "syncDate"
        end
      end
    end
  end
end
