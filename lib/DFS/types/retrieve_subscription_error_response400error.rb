# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details of the error.
    class RetrieveSubscriptionErrorResponse400Error < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false
    end
  end
end
