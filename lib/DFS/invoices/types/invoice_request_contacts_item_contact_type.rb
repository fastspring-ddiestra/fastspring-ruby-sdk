# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Invoices
    module Types
      module InvoiceRequestContactsItemContactType
        extend DFS::Internal::Types::Enum

        DELIVER_TO = "deliverTo"
        BILL_TO = "billTo"
      end
    end
  end
end
