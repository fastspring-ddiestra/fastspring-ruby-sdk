# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Products
    module Types
      # The price for the trial period in different currencies. This is mandatory if `paidTrial` is true.
      class CreateoneormorenewproductsRequestProductsItemPricingTrialPrice < Internal::Types::Model
        field :usd, -> { Float }, optional: true, nullable: false, api_name: "USD"

        field :eur, -> { Float }, optional: true, nullable: false, api_name: "EUR"
      end
    end
  end
end
