# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Active date range for the coupon. Returns `{}` when no date restrictions are configured.
    class CouponResponseAvailable < Internal::Types::Model
      field :start, -> { String }, optional: true, nullable: false

      field :end_, -> { String }, optional: true, nullable: false, api_name: "end"
    end
  end
end
