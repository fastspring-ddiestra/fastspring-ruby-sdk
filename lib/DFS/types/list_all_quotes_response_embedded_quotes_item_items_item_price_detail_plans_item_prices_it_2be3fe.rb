# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem < Internal::Types::Model
      field :min, -> { Integer }, optional: true, nullable: false

      field :with_tax_unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "withTaxUnitNetPrice"

      field :without_tax_unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxUnitNetPrice"

      field :without_tax_unit_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxUnitDiscountAmount"

      field :with_tax_unit_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "withTaxUnitDiscountAmount"

      field :discount_percent, -> { Float }, optional: true, nullable: false, api_name: "discountPercent"

      field :type, -> { String }, optional: true, nullable: false
    end
  end
end
