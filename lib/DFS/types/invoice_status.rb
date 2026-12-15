# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module InvoiceStatus
      extend DFS::Internal::Types::Enum

      CANCELED = "CANCELED"
      OPEN = "OPEN"
      PAYMENT_ACCEPTED = "PAYMENT_ACCEPTED"
      COMPLETE = "COMPLETE"
      PAID = "PAID"
      PENDING = "PENDING"
      VOID = "VOID"
    end
  end
end
