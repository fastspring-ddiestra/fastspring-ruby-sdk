# frozen_string_literal: true

module DFS
  module Orders
    module Types
      class RetrieveOrdersRequest < Internal::Types::Model
        field :order_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
