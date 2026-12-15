# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Quotes
    module Types
      # Address of the quote recipient.
      class UpdateQuoteRequestRecipientAddress < Internal::Types::Model
        field :address_line1, -> { String }, optional: true, nullable: false, api_name: "addressLine1"

        field :address_line2, -> { String }, optional: true, nullable: true, api_name: "addressLine2"

        field :city, -> { String }, optional: true, nullable: false

        field :country, -> { String }, optional: false, nullable: false

        field :postal_code, -> { String }, optional: false, nullable: false, api_name: "postalCode"

        field :region, -> { String }, optional: true, nullable: false
      end
    end
  end
end
