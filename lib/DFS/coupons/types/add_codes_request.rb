# frozen_string_literal: true

module DFS
  module Coupons
    module Types
      class AddCodesRequest < Internal::Types::Model
        field :coupon_id, -> { String }, optional: false, nullable: false

        field :codes, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end
