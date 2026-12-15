# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostSubscriptionAsyncResponseRequestFilter < Internal::Types::Model
      field :start_date, -> { String }, optional: true, nullable: false, api_name: "startDate"

      field :end_date, -> { String }, optional: true, nullable: false, api_name: "endDate"

      field :product_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "productNames"

      field :country_names, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "countryNames"
    end
  end
end
