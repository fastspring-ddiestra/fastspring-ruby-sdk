# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class EstimateSubscriptionErrorResponse404 < Internal::Types::Model
      field :status, -> { String }, optional: true, nullable: false

      field :subscription, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::EstimateSubscriptionErrorResponse404Error }, optional: true, nullable: false
    end
  end
end
