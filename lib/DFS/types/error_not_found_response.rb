# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Standard error response for a 404 Not Found status.
    class ErrorNotFoundResponse < Internal::Types::Model
      field :status, -> { String }, optional: true, nullable: false

      field :timestamp, -> { String }, optional: true, nullable: false

      field :id, -> { String }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false

      field :details, -> { String }, optional: true, nullable: false
    end
  end
end
