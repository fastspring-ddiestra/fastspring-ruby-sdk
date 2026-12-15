# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Coupons
    module Types
      # Localized description of the discount, visible to customers at
      # checkout. Provide each translation as a key-value pair using the
      # ISO 639-1 language code as the key (e.g. `en`, `de`, `fr`).
      class CouponRequestReason < Internal::Types::Model
        field :en, -> { String }, optional: true, nullable: false
      end
    end
  end
end
