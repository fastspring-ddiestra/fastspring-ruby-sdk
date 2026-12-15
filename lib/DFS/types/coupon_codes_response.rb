# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class CouponCodesResponse < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :codes, -> { Internal::Types::Array[String] }, optional: true, nullable: false
    end
  end
end
