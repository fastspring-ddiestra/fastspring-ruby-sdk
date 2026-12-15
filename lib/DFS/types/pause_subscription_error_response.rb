# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error response schema when pausing a subscription fails.
    class PauseSubscriptionErrorResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::PauseSubscriptionErrorResponseError }, optional: true, nullable: false
    end
  end
end
