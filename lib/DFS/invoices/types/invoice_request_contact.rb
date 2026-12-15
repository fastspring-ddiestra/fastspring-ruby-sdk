# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Invoices
    module Types
      class InvoiceRequestContact < Internal::Types::Model
        field :email, -> { String }, optional: false, nullable: false

        field :first_name, -> { String }, optional: false, nullable: false, api_name: "firstName"

        field :last_name, -> { String }, optional: false, nullable: false, api_name: "lastName"

        field :phone_number, -> { String }, optional: true, nullable: false, api_name: "phoneNumber"

        field :company_name, -> { String }, optional: true, nullable: false, api_name: "companyName"

        field :website, -> { String }, optional: true, nullable: false

        field :full_name, -> { String }, optional: true, nullable: false, api_name: "fullName"
      end
    end
  end
end
