# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Invoices
    module Types
      # Organization associated with the contact.
      class InvoiceRequestContactsItemOrganization < Internal::Types::Model
        field :organization_name, -> { String }, optional: true, nullable: false, api_name: "organizationName"

        field :organization_type, -> { String }, optional: true, nullable: false, api_name: "organizationType"

        field :organization_reference, -> { String }, optional: true, nullable: false, api_name: "organizationReference"
      end
    end
  end
end
