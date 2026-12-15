# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Map of error codes (or field names) to human-readable messages.
    class PostReturns400ErrorResponseReturnsItemError < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false
    end
  end
end
