# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GetOrdersByIDNotesItem < Internal::Types::Model
      field :note, -> { String }, optional: true, nullable: false

      field :creator, -> { String }, optional: true, nullable: false
    end
  end
end
