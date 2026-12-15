# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error response returned when the request fails.
    class ErrorResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { Internal::Types::Hash[String, String] }, optional: true, nullable: false
    end
  end
end
