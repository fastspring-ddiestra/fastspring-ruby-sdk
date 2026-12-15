# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Customer address.
    class ProformaCreateInvoiceResponseContactAddress < Internal::Types::Model
      field :account_id, -> { String }, optional: true, nullable: false, api_name: "accountId"

      field :address_line1, -> { String }, optional: true, nullable: false, api_name: "addressLine1"

      field :city, -> { String }, optional: true, nullable: false

      field :region, -> { String }, optional: true, nullable: false

      field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"

      field :country, -> { String }, optional: true, nullable: false
    end
  end
end
