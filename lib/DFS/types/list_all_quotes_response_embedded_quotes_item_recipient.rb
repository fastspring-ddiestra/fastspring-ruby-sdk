# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Recipient information for the quote.
    class ListAllQuotesResponseEmbeddedQuotesItemRecipient < Internal::Types::Model
      field :company, -> { String }, optional: true, nullable: true

      field :email, -> { String }, optional: true, nullable: false

      field :first, -> { String }, optional: true, nullable: false

      field :last, -> { String }, optional: true, nullable: false

      field :phone, -> { String }, optional: true, nullable: false

      field :user_id, -> { String }, optional: true, nullable: true, api_name: "userId"
    end
  end
end
