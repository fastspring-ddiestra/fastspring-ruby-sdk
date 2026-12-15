# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItem < Internal::Types::Model
      field :path, -> { String }, optional: true, nullable: false

      field :show_unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "showUnitListPrice"

      field :show_unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "showUnitNetPrice"

      field :show_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "showExtendedNetPrice"

      field :show_extended_list_price, -> { Float }, optional: true, nullable: false, api_name: "showExtendedListPrice"

      field :show_unit_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "showUnitDiscountAmount"

      field :show_extended_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "showExtendedDiscountAmount"

      field :show_extended_taxes, -> { Float }, optional: true, nullable: false, api_name: "showExtendedTaxes"

      field :show_tax_percent, -> { Float }, optional: true, nullable: false, api_name: "showTaxPercent"

      field :subscription_unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "subscriptionUnitListPrice"

      field :subscription_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "subscriptionExtendedNetPrice"

      field :subscription_unit_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "subscriptionUnitDiscountAmount"

      field :subscription_tax_mode, -> { String }, optional: true, nullable: false, api_name: "subscriptionTaxMode"

      field :unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "unitListPrice"

      field :unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "unitNetPrice"

      field :unit_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "unitDiscountAmount"

      field :extended_list_price, -> { Float }, optional: true, nullable: false, api_name: "extendedListPrice"

      field :extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "extendedNetPrice"

      field :extended_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "extendedDiscountAmount"

      field :with_tax_unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "withTaxUnitListPrice"

      field :with_tax_unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "withTaxUnitNetPrice"

      field :with_tax_unit_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "withTaxUnitDiscountAmount"

      field :with_tax_extended_list_price, -> { Float }, optional: true, nullable: false, api_name: "withTaxExtendedListPrice"

      field :with_tax_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "withTaxExtendedNetPrice"

      field :with_tax_extended_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "withTaxExtendedDiscountAmount"

      field :without_tax_unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxUnitListPrice"

      field :without_tax_unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxUnitNetPrice"

      field :without_tax_unit_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxUnitDiscountAmount"

      field :without_tax_extended_list_price, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxExtendedListPrice"

      field :without_tax_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxExtendedNetPrice"

      field :without_tax_extended_discount_amount, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxExtendedDiscountAmount"

      field :discount_percent, -> { Float }, optional: true, nullable: false, api_name: "discountPercent"

      field :with_tax_unit_product_discount, -> { Float }, optional: true, nullable: false, api_name: "withTaxUnitProductDiscount"

      field :with_tax_extended_product_discount, -> { Float }, optional: true, nullable: false, api_name: "withTaxExtendedProductDiscount"

      field :without_tax_unit_product_discount, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxUnitProductDiscount"

      field :without_tax_extended_product_discount, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxExtendedProductDiscount"

      field :product_discount_percent, -> { Float }, optional: true, nullable: false, api_name: "productDiscountPercent"

      field :rounded_without_tax_unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "roundedWithoutTaxUnitNetPrice"

      field :rounded_without_tax_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "roundedWithoutTaxExtendedNetPrice"

      field :rounded_extended_taxes, -> { Float }, optional: true, nullable: false, api_name: "roundedExtendedTaxes"

      field :rounded_with_tax_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "roundedWithTaxExtendedNetPrice"

      field :unit_taxes, -> { Float }, optional: true, nullable: false, api_name: "unitTaxes"

      field :extended_taxes, -> { Float }, optional: true, nullable: false, api_name: "extendedTaxes"

      field :tax_percent, -> { Float }, optional: true, nullable: false, api_name: "taxPercent"

      field :source_list_price, -> { Float }, optional: true, nullable: false, api_name: "sourceListPrice"

      field :source_currency, -> { String }, optional: true, nullable: false, api_name: "sourceCurrency"

      field :line_number, -> { String }, optional: true, nullable: false, api_name: "lineNumber"

      field :withholding_amount, -> { Float }, optional: true, nullable: false, api_name: "withholdingAmount"

      field :withholding_amount_usd, -> { Float }, optional: true, nullable: false, api_name: "withholdingAmountUSD"

      field :rules, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemRulesItem] }, optional: true, nullable: false

      field :effective_tax_mode, -> { String }, optional: true, nullable: false, api_name: "effectiveTaxMode"

      field :date_limits_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "dateLimitsEnabled"

      field :discount_tiers, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemPriceDetailPlansItemPricesItemDiscountTiersItem] }, optional: true, nullable: false, api_name: "discountTiers"

      field :discounts, -> { Internal::Types::Array[DFS::Types::DiscountApplied] }, optional: true, nullable: false

      field :with_tax_store_currency_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "withTaxStoreCurrencyExtendedNetPrice"

      field :with_tax_usd_extended_net_price, -> { Float }, optional: true, nullable: false, api_name: "withTaxUSDExtendedNetPrice"

      field :tax_code, -> { String }, optional: true, nullable: false, api_name: "taxCode"

      field :tax_format, -> { String }, optional: true, nullable: false, api_name: "taxFormat"

      field :pricing_plan_renew, -> { String }, optional: true, nullable: false, api_name: "pricingPlanRenew"

      field :custom_price, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "customPrice"

      field :paid_trial, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "paidTrial"

      field :payment_required, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "paymentRequired"

      field :reactivation_enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "reactivationEnabled"

      field :reactivation_expiration_days, -> { Integer }, optional: true, nullable: false, api_name: "reactivationExpirationDays"

      field :tax_exempted_unit_amount, -> { Float }, optional: true, nullable: false, api_name: "taxExemptedUnitAmount"

      field :tax_exempted_extended_amount, -> { Float }, optional: true, nullable: false, api_name: "taxExemptedExtendedAmount"

      field :without_tax_exemption_unit_net_price, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxExemptionUnitNetPrice"

      field :without_tax_exemption_unit_list_price, -> { Float }, optional: true, nullable: false, api_name: "withoutTaxExemptionUnitListPrice"

      field :quantity, -> { Integer }, optional: true, nullable: false

      field :discount_path, -> { String }, optional: true, nullable: false, api_name: "discountPath"
    end
  end
end
