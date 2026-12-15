# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Per-currency flat discount amounts. Required when `type` is `flat`. All values must be greater than `0`.
    class DiscountConfigAmount < Internal::Types::Model
      field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"

      field :eur, -> { Float }, optional: true, nullable: false, api_name: "EUR"

      field :gbp, -> { Float }, optional: true, nullable: false, api_name: "GBP"
    end
  end
end
