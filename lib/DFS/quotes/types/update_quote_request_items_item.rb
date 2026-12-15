# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Quotes
    module Types
      # Item definition for the quote.
      class UpdateQuoteRequestItemsItem < Internal::Types::Model
        field :product, -> { String }, optional: false, nullable: false

        field :quantity, -> { Integer }, optional: true, nullable: false

        field :unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "unitListPrice"

        field :attributes, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: true
      end
    end
  end
end
