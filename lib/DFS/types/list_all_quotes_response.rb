# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ListAllQuotesResponse < Internal::Types::Model
      field :embedded, -> { DFS::Types::ListAllQuotesResponseEmbedded }, optional: true, nullable: false, api_name: "_embedded"
    end
  end
end
