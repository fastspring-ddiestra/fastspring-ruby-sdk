# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Localized display and summary of the product.
    class QuoteItemsItemProductDescriptions < Internal::Types::Model
      field :display, -> { DFS::Types::QuoteItemsItemProductDescriptionsDisplay }, optional: true, nullable: false

      field :summary, -> { DFS::Types::QuoteItemsItemProductDescriptionsSummary }, optional: true, nullable: false
    end
  end
end
