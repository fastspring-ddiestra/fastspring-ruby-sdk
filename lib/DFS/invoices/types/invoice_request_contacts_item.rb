# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Invoices
    module Types
      class InvoiceRequestContactsItem < Internal::Types::Model
        field :contact_type, -> { DFS::Invoices::Types::InvoiceRequestContactsItemContactType }, optional: false, nullable: false, api_name: "contactType"

        field :contact, -> { DFS::Invoices::Types::InvoiceRequestContact }, optional: false, nullable: false

        field :address, -> { DFS::Invoices::Types::InvoiceRequestContactsItemAddress }, optional: true, nullable: false

        field :organization, -> { DFS::Invoices::Types::InvoiceRequestContactsItemOrganization }, optional: true, nullable: false
      end
    end
  end
end
