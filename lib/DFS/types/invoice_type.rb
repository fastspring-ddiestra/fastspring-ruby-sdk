# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module InvoiceType
      extend DFS::Internal::Types::Enum

      CREDIT_MEMO = "CREDIT_MEMO"
      INVOICE = "INVOICE"
      FULL_TAX_REFUND = "FULL_TAX_REFUND"
      PARTIAL_REFUND = "PARTIAL_REFUND"
      FULL_REFUND = "FULL_REFUND"
      PAYMENT_INVOICE = "PAYMENT_INVOICE"
    end
  end
end
