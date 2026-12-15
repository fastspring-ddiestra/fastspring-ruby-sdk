# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Error response when a subscription can't be converted (not found, not canceled or deactivated, or payment already
    # collected).
    class ConvertSubscriptionErrorResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :error, -> { DFS::Types::ConvertSubscriptionErrorResponseError }, optional: true, nullable: false
    end
  end
end
