# frozen_string_literal: true

module DFS
  module Coupons
    module Codes
      module Types
        class ListCodesRequest < Internal::Types::Model
          field :coupon_id, -> { String }, optional: false, nullable: false
        end
      end
    end
  end
end
