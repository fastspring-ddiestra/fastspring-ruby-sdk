# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class GroupingCriteriaPaymentMethodsItem < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: false

      field :ending, -> { String }, optional: true, nullable: false
    end
  end
end
