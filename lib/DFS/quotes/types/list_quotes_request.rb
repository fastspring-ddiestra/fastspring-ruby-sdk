# frozen_string_literal: true

module DFS
  module Quotes
    module Types
      class ListQuotesRequest < Internal::Types::Model
        field :created_email, -> { String }, optional: true, nullable: false, api_name: "createdEmail"

        field :only_quote_id, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "onlyQuoteId"

        field :statuses, -> { DFS::Quotes::Types::ListQuotesRequestStatusesItem }, optional: true, nullable: false
      end
    end
  end
end
