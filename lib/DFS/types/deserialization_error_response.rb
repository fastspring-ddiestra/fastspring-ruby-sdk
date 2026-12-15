# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Returned as a true `400 Bad Request` when the request body contains
    # unknown or unsupported fields.
    class DeserializationErrorResponse < Internal::Types::Model
      field :message, -> { String }, optional: true, nullable: false

      field :params, -> { Internal::Types::Array[Object] }, optional: true, nullable: false
    end
  end
end
