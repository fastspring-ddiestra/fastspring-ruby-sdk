# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GroupingCriteriaIntervalItem < Internal::Types::Model
      field :unit, -> { String }, optional: true, nullable: false

      field :length, -> { Integer }, optional: true, nullable: false
    end
  end
end
