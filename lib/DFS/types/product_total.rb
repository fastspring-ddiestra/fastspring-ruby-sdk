# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Item total including applicable taxes in the group currency.
    class ProductTotal < Internal::Types::Model
      field :total, -> { Float }, optional: true, nullable: false

      field :total_display, -> { String }, optional: true, nullable: false, api_name: "totalDisplay"
    end
  end
end
