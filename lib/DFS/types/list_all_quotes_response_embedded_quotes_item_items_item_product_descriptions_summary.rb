# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Localized summary text.
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsSummary < Internal::Types::Model
      field :en, -> { String }, optional: true, nullable: false
    end
  end
end
