# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetReturnsResponse < Internal::Types::Model
      field :returns, -> { Internal::Types::Array[DFS::Types::GetReturnsResponseReturnsItem] }, optional: true, nullable: false
    end
  end
end
