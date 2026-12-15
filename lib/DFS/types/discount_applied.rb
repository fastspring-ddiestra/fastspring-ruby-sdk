# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Discount applied to a subscription.
    class DiscountApplied < Internal::Types::Model
      field :discount_type, -> { String }, optional: true, nullable: false, api_name: "discountType"

      field :discount_duration, -> { Integer }, optional: true, nullable: false, api_name: "discountDuration"

      field :discount_path, -> { String }, optional: true, nullable: false, api_name: "discountPath"

      field :discount_unit_amount, -> { Float }, optional: true, nullable: false, api_name: "discountUnitAmount"

      field :discount_percent, -> { Float }, optional: true, nullable: false, api_name: "discountPercent"
    end
  end
end
