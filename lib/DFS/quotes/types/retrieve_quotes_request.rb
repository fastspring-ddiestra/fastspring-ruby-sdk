# frozen_string_literal: true

module DFS
  module Quotes
    module Types
      class RetrieveQuotesRequest < Internal::Types::Model
        field :quote_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
