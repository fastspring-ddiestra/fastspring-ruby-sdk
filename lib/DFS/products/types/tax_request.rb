# frozen_string_literal: true

module DFS
  module Products
    module Types
      class TaxRequest < Internal::Types::Model
        field :page, -> { Integer }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false

        field :groups, -> { Internal::Types::Array[DFS::Types::TaxGroup] }, optional: false, nullable: false
      end
    end
  end
end
