# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error payload returned when the request body is invalid (e.g., missing required group fields).
    class TaxErrorResponse400 < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::TaxErrorResponse400Error }, optional: true, nullable: false
    end
  end
end
