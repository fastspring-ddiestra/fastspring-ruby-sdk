# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class QuoteItemsItemPriceDetailPlansItem < Internal::Types::Model
      field :path, -> { String }, optional: true, nullable: false

      field :interval, -> { String }, optional: true, nullable: false

      field :interval_length, -> { Integer }, optional: true, nullable: false, api_name: "intervalLength"

      field :prices, -> { Internal::Types::Array[DFS::Types::QuoteItemsItemPriceDetailPlansItemPricesItem] }, optional: true, nullable: false
    end
  end
end
