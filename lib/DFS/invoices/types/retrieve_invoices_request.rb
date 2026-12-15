# frozen_string_literal: true

module DFS
  module Invoices
    module Types
      class RetrieveInvoicesRequest < Internal::Types::Model
        field :invoice_id, -> { String }, optional: false, nullable: false, api_name: "invoiceId"
      end
    end
  end
end
