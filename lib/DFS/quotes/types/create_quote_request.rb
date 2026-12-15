# frozen_string_literal: true

module DFS
  module Quotes
    module Types
      class CreateQuoteRequest < Internal::Types::Model
        field :items, -> { Internal::Types::Array[DFS::Quotes::Types::CreateQuoteRequestItemsItem] }, optional: false, nullable: false

        field :name, -> { String }, optional: false, nullable: false

        field :recipient, -> { DFS::Quotes::Types::CreateQuoteRequestRecipient }, optional: false, nullable: false

        field :recipient_address, -> { DFS::Quotes::Types::CreateQuoteRequestRecipientAddress }, optional: false, nullable: false, api_name: "recipientAddress"

        field :coupon, -> { String }, optional: true, nullable: true

        field :currency, -> { String }, optional: true, nullable: false

        field :expiration_date_days, -> { Integer }, optional: true, nullable: false, api_name: "expirationDateDays"

        field :fulfillment_term, -> { DFS::Quotes::Types::CreateQuoteRequestFulfillmentTerm }, optional: true, nullable: false, api_name: "fulfillmentTerm"

        field :notes, -> { String }, optional: true, nullable: false

        field :net_terms_days, -> { Integer }, optional: true, nullable: false, api_name: "netTermsDays"

        field :tags, -> { Internal::Types::Array[DFS::Quotes::Types::CreateQuoteRequestTagsItem] }, optional: true, nullable: false

        field :tax_id, -> { String }, optional: true, nullable: true, api_name: "taxId"

        field :source, -> { String }, optional: true, nullable: false

        field :source_ip, -> { String }, optional: true, nullable: false, api_name: "sourceIP"
      end
    end
  end
end
