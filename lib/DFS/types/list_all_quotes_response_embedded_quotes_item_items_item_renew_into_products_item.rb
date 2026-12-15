# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of the product that this item renews into.
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemRenewIntoProductsItem < Internal::Types::Model
      field :renew_into_product_id, -> { String }, optional: true, nullable: false, api_name: "renewIntoProductId"

      field :renew_into_path, -> { String }, optional: true, nullable: false, api_name: "renewIntoPath"

      field :renew_into_price, -> { Float }, optional: true, nullable: false, api_name: "renewIntoPrice"

      field :renew_into_period, -> { String }, optional: true, nullable: false, api_name: "renewIntoPeriod"

      field :renew_into_level, -> { Integer }, optional: true, nullable: false, api_name: "renewIntoLevel"

      field :renew_into_interval_count, -> { String }, optional: true, nullable: false, api_name: "renewIntoIntervalCount"

      field :renew_into_upcoming_product, -> { String }, optional: true, nullable: false, api_name: "renewIntoUpcomingProduct"
    end
  end
end
