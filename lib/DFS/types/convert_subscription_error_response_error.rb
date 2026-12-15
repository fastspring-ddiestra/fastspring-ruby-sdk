# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the error encountered.
    class ConvertSubscriptionErrorResponseError < Internal::Types::Model
      field :subscription_convert, -> { String }, optional: true, nullable: false, api_name: "subscription.convert"
    end
  end
end
