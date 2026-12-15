# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Customer contact details.
    class ProformaCreateInvoiceResponseContact < Internal::Types::Model
      field :email, -> { String }, optional: true, nullable: false

      field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

      field :phone, -> { String }, optional: true, nullable: false

      field :company, -> { String }, optional: true, nullable: false

      field :address, -> { DFS::Types::ProformaCreateInvoiceResponseContactAddress }, optional: true, nullable: false
    end
  end
end
