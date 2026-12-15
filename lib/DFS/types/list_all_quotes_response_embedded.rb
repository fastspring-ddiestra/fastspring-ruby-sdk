# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Embedded wrapper containing the quotes array.
    class ListAllQuotesResponseEmbedded < Internal::Types::Model
      field :quotes, -> { Internal::Types::Array[DFS::Types::ListAllQuotesResponseEmbeddedQuotesItem] }, optional: true, nullable: false
    end
  end
end
