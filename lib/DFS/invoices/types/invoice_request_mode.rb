# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Invoices
    module Types
      module InvoiceRequestMode
        extend DFS::Internal::Types::Enum

        TEST = "TEST"
        LIVE = "LIVE"
      end
    end
  end
end
