# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error details.
    class TaxErrorResponse400Error < Internal::Types::Model
      field :message, -> { String }, optional: true, nullable: false
    end
  end
end
