# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Quotes
    module Types
      module CreateQuoteRequestFulfillmentTerm
        extend DFS::Internal::Types::Enum

        ON_PAYMENT = "ON_PAYMENT"
        ON_QUOTE_ACCEPTANCE = "ON_QUOTE_ACCEPTANCE"
      end
    end
  end
end
