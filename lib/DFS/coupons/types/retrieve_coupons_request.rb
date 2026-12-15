# frozen_string_literal: true

module DFS
  module Coupons
    module Types
      class RetrieveCouponsRequest < Internal::Types::Model
        field :coupon_id, -> { String }, optional: false, nullable: false

        field :expand, -> { Internal::Types::Boolean }, optional: true, nullable: false
      end
    end
  end
end
