# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class CoTermDeleteResponseSubscriptionsItem < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :status, -> { String }, optional: true, nullable: false
    end
  end
end
