# frozen_string_literal: true

module DFS
  module Returns
    module Types
      class PostReturnsRequest < Internal::Types::Model
        field :returns, -> { Internal::Types::Array[DFS::Returns::Types::PostReturnsRequestReturnsItem] }, optional: false, nullable: false
      end
    end
  end
end
