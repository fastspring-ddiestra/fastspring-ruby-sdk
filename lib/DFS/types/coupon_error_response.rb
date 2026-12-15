# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Returned for validation failures and request errors.
    #
    # **Note:** These errors return `200 OK`. Always check the `result`
    # field rather than relying on the HTTP status code alone.
    class CouponErrorResponse < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { DFS::Types::CouponErrorResponseResult }, optional: true, nullable: false

      field :error, -> { String }, optional: true, nullable: false
    end
  end
end
