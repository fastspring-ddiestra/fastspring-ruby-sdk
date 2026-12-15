# frozen_string_literal: true

module DFS
  module Returns
    module Types
      class RetrieveReturnsRequest < Internal::Types::Model
        field :return_id, -> { String }, optional: false, nullable: false
      end
    end
  end
end
