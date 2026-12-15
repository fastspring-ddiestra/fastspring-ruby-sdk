# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Coupons
    module Types
      class ListCouponsResponse < Internal::Types::Model
        field :coupons, -> { Internal::Types::Array[String] }, optional: true, nullable: false
      end
    end
  end
end
