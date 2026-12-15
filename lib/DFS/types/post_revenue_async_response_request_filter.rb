# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostRevenueAsyncResponseRequestFilter < Internal::Types::Model
      field :start_date, -> { String }, optional: true, nullable: false, api_name: "startDate"

      field :end_date, -> { String }, optional: true, nullable: false, api_name: "endDate"

      field :sync_date, -> { String }, optional: true, nullable: false, api_name: "syncDate"

      field :product_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "productNames"

      field :product_paths, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "productPaths"

      field :country_iso, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "countryISO"
    end
  end
end
