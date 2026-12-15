# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Present only when `result` is `error`.
    class ChargeSubscriptionResponseSubscriptionsItemError < Internal::Types::Model
      field :subscription, -> { String }, optional: true, nullable: false

      field :reason_code_message, -> { String }, optional: true, nullable: false, api_name: "reasonCodeMessage"

      field :retry_, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "retry"
    end
  end
end
