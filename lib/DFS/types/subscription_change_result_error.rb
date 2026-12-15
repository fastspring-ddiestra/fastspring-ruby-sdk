# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error details if the operation failed for this subscription.
    class SubscriptionChangeResultError < Internal::Types::Model
      field :code, -> { String }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: false
    end
  end
end
