# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Information about the user who created this quote.
    class ListAllQuotesResponseEmbeddedQuotesItemCreatedBy < Internal::Types::Model
      field :company, -> { String }, optional: true, nullable: false

      field :email, -> { String }, optional: true, nullable: false

      field :first, -> { String }, optional: true, nullable: false

      field :last, -> { String }, optional: true, nullable: false

      field :phone, -> { String }, optional: true, nullable: true

      field :user_id, -> { String }, optional: true, nullable: true, api_name: "userId"
    end
  end
end
