# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Returns
    module Types
      module PostReturnsRequestReturnsItemReason
        extend DFS::Internal::Types::Enum

        COMPATIBILITY_ISSUE = "COMPATIBILITY_ISSUE"
        DISCOUNT = "DISCOUNT"
        DUPLICATE_ORDER = "DUPLICATE_ORDER"
        FRAUD = "FRAUD"
        ORDER_ERROR = "ORDER_ERROR"
        PRODUCT_DIFFERENCE = "PRODUCT_DIFFERENCE"
        PRODUCT_NOT_RECEIVED = "PRODUCT_NOT_RECEIVED"
        TAX_REFUND = "TAX_REFUND"
        OTHER = "OTHER"
        NONE = "NONE"
      end
    end
  end
end
