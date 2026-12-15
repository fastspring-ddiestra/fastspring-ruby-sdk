# frozen_string_literal: true

module DFS
  module Quotes
    module Types
      class UpdateQuoteRequest < Internal::Types::Model
        field :quote_id, -> { String }, optional: false, nullable: false

        field :currency, -> { String }, optional: false, nullable: false

        field :expiration_date_days, -> { Integer }, optional: false, nullable: false, api_name: "expirationDateDays"

        field :fulfillment_term, -> { DFS::Quotes::Types::UpdateQuoteRequestFulfillmentTerm }, optional: false, nullable: false, api_name: "fulfillmentTerm"

        field :items, -> { Internal::Types::Array[DFS::Quotes::Types::UpdateQuoteRequestItemsItem] }, optional: false, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :recipient, -> { DFS::Quotes::Types::UpdateQuoteRequestRecipient }, optional: false, nullable: false

        field :recipient_address, -> { DFS::Quotes::Types::UpdateQuoteRequestRecipientAddress }, optional: false, nullable: false, api_name: "recipientAddress"

        field :coupon, -> { String }, optional: true, nullable: true

        field :notes, -> { String }, optional: true, nullable: false

        field :net_terms_days, -> { Integer }, optional: true, nullable: false, api_name: "netTermsDays"

        field :status, -> { DFS::Quotes::Types::UpdateQuoteRequestStatus }, optional: true, nullable: false

        field :tags, -> { Internal::Types::Array[DFS::Quotes::Types::UpdateQuoteRequestTagsItem] }, optional: true, nullable: false

        field :tax_id, -> { String }, optional: true, nullable: true, api_name: "taxId"

        field :source, -> { String }, optional: true, nullable: false

        field :source_ip, -> { String }, optional: true, nullable: false, api_name: "sourceIP"

        field :invoice_id, -> { String }, optional: true, nullable: false, api_name: "invoiceId"
      end
    end
  end
end
