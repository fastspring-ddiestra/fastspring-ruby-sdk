# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem < Internal::Types::Model
      field :name, -> { String }, optional: true, nullable: false

      field :reason, -> { String }, optional: true, nullable: false

      field :output_currency, -> { String }, optional: true, nullable: true, api_name: "outputCurrency"

      field :trial, -> { String }, optional: true, nullable: true

      field :end_price, -> { String }, optional: true, nullable: true, api_name: "endPrice"

      field :price_model, -> { String }, optional: true, nullable: true, api_name: "priceModel"

      field :start_price, -> { String }, optional: true, nullable: true, api_name: "startPrice"

      field :description, -> { String }, optional: true, nullable: true

      field :operation, -> { String }, optional: true, nullable: true

      field :operation2, -> { String }, optional: true, nullable: true

      field :tax_mode, -> { String }, optional: true, nullable: true, api_name: "taxMode"

      field :tax_rate, -> { String }, optional: true, nullable: true, api_name: "taxRate"

      field :tax_exempt, -> { String }, optional: true, nullable: true, api_name: "taxExempt"

      field :unit_price, -> { String }, optional: true, nullable: true, api_name: "unitPrice"

      field :unit_total, -> { String }, optional: true, nullable: true, api_name: "unitTotal"

      field :effective_tax_rate, -> { String }, optional: true, nullable: true, api_name: "effectiveTaxRate"

      field :quantity, -> { String }, optional: true, nullable: true

      field :with_tax_net_unit_round_amount, -> { String }, optional: true, nullable: true, api_name: "withTaxNetUnitRoundAmount"
    end
  end
end
