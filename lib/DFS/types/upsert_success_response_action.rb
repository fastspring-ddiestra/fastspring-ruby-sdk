# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module UpsertSuccessResponseAction
      extend DFS::Internal::Types::Enum

      COUPON_CREATE = "coupon.create"
      COUPON_UPDATE = "coupon.update"
    end
  end
end
