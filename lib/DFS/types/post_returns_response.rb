# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class PostReturnsResponse < Internal::Types::Model
      field :returns, -> { Internal::Types::Array[DFS::Types::PostReturnsResponseReturnsItem] }, optional: true, nullable: false
    end
  end
end
