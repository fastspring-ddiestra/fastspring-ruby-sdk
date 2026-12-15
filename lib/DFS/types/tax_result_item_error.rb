# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error payload when previewing the item failed. Present only on items that could not be evaluated.
    class TaxResultItemError < Internal::Types::Model
      field :message, -> { String }, optional: true, nullable: false
    end
  end
end
