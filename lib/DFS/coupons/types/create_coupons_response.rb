# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Coupons
    module Types
      class CreateCouponsResponse < Internal::Types::Model
        extend DFS::Internal::Types::Union

        discriminant :result

        member -> { DFS::Types::UpsertSuccessResponse }, key: "SUCCESS"

        member -> { DFS::Types::CouponErrorResponse }, key: "ERROR"
      end
    end
  end
end
