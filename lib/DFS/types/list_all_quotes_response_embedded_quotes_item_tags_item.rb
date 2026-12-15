# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # A custom key-value pair for tagging.
    class ListAllQuotesResponseEmbeddedQuotesItemTagsItem < Internal::Types::Model
      field :key, -> { String }, optional: true, nullable: false

      field :value, -> { String }, optional: true, nullable: false
    end
  end
end
