# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    module QuoteStatus
      extend DFS::Internal::Types::Enum

      OPEN = "OPEN"
      CANCELED = "CANCELED"
      AWAITING_PAYMENT = "AWAITING_PAYMENT"
      COMPLETED = "COMPLETED"
      EXPIRED = "EXPIRED"
    end
  end
end
