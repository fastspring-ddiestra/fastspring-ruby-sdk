# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class ErrorResponseV2 < Internal::Types::Model
      field :code, -> { String }, optional: false, nullable: false

      field :message, -> { String }, optional: false, nullable: false
    end
  end
end
