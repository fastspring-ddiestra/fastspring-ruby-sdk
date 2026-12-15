# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetEventsResponseUnprocessedEventsItemDataLookup < Internal::Types::Model
      field :global, -> { String }, optional: true, nullable: false
    end
  end
end
