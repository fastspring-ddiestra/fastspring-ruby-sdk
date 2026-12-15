# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error response schema when resuming a subscription fails.
    class ResumeSubscriptionErrorResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::ResumeSubscriptionErrorResponseError }, optional: true, nullable: false
    end
  end
end
