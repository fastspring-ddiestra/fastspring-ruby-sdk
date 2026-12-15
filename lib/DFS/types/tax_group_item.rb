# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class TaxGroupItem < Internal::Types::Model
      field :product, -> { String }, optional: false, nullable: false

      field :pricing, -> { DFS::Types::TaxGroupItemPricing }, optional: true, nullable: false
    end
  end
end
