# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of any errors encountered during the API call.
    class GetOrdersByIDErrorOrdersItemError < Internal::Types::Model
      field :order, -> { String }, optional: true, nullable: false
    end
  end
end
