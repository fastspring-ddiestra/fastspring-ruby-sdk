# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Result of creating or updating the offers of one product.
    class ProductOffersResponses < Internal::Types::Model
      field :product, -> { String }, optional: true, nullable: false

      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false
    end
  end
end
