# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Localized display text.
    class ListAllQuotesResponseEmbeddedQuotesItemItemsItemProductDescriptionsDisplay < Internal::Types::Model
      field :en, -> { String }, optional: true, nullable: false
    end
  end
end
