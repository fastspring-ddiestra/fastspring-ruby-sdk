# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostReturns400ErrorResponse < Internal::Types::Model
      field :returns, -> { Internal::Types::Array[DFS::Types::PostReturns400ErrorResponseReturnsItem] }, optional: true, nullable: false
    end
  end
end
