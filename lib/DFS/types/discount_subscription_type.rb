# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module DiscountSubscriptionType
      extend DFS::Internal::Types::Enum

      AMOUNT = "amount"
      PERCENT = "percent"
    end
  end
end
