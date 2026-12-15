# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetAllOrdersOrdersItem < Internal::Types::Model
      extend DFS::Internal::Types::Union

      member -> { String }

      member -> { DFS::Types::GetOrdersByID }
    end
  end
end
