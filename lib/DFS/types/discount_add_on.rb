# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Discount applied to a subscription, note: it is a bit different from DiscountApplied.
    class DiscountAddOn < Internal::Types::Model
      field :apply_discount_immediately, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "applyDiscountImmediately"

      field :discount_path, -> { String }, optional: true, nullable: false, api_name: "discountPath"

      field :discount_duration, -> { String }, optional: true, nullable: false, api_name: "discountDuration"

      field :percent_value, -> { Float }, optional: true, nullable: false, api_name: "percentValue"

      field :discount_value, -> { Float }, optional: true, nullable: false, api_name: "discountValue"
    end
  end
end
