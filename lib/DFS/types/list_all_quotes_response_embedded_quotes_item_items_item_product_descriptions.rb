# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Localized display and summary of the product.
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptions < Internal::Types::Model
      field :display, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsDisplay }, optional: true, nullable: false

      field :summary, -> { DFS::Types::ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsSummary }, optional: true, nullable: false
    end
  end
end
