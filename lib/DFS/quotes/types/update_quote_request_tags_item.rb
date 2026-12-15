# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Quotes
    module Types
      # Key-value pair for tags.
      class UpdateQuoteRequestTagsItem < Internal::Types::Model
        field :key, -> { String }, optional: true, nullable: false

        field :value, -> { String }, optional: true, nullable: false
      end
    end
  end
end
