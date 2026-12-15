# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Display information for the product in different languages.
    class GetProductsByPthProductsItemDisplay < Internal::Types::Model
      field :en, -> { String }, optional: true, nullable: false
    end
  end
end
