# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Quotes
    module Types
      # Recipient (contact) information for the quote.
      class UpdateQuoteRequestRecipient < Internal::Types::Model
        field :company, -> { String }, optional: true, nullable: false

        field :email, -> { String }, optional: false, nullable: false

        field :first, -> { String }, optional: false, nullable: false

        field :last, -> { String }, optional: false, nullable: false

        field :phone, -> { String }, optional: true, nullable: true
      end
    end
  end
end
