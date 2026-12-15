# frozen_string_literal: true

module DFS
  module Products
    module Price
      module Types
        class ListPriceRequest < Internal::Types::Model
          field :country, -> { String }, optional: true, nullable: false

          field :currency, -> { String }, optional: true, nullable: false

          field :limit, -> { Integer }, optional: true, nullable: false

          field :page, -> { Integer }, optional: true, nullable: false
        end
      end
    end
  end
end
