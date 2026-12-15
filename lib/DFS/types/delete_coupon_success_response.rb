# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class DeleteCouponSuccessResponse < Internal::Types::Model
      field :coupon, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { DFS::Types::DeleteCouponSuccessResponseResult }, optional: true, nullable: false

      field :error, -> { String }, optional: true, nullable: false
    end
  end
end
