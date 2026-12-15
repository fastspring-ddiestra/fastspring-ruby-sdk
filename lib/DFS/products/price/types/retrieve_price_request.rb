# frozen_string_literal: true

module DFS
  module Products
    module Price
      module Types
        class RetrievePriceRequest < Internal::Types::Model
          field :product_path, -> { String }, optional: false, nullable: false

          field :country, -> { String }, optional: true, nullable: false

          field :currency, -> { String }, optional: true, nullable: false
        end
      end
    end
  end
end
