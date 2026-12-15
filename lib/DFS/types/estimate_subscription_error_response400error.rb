# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class EstimateSubscriptionErrorResponse400Error < Internal::Types::Model
      field :message, -> { String }, optional: true, nullable: false
    end
  end
end
