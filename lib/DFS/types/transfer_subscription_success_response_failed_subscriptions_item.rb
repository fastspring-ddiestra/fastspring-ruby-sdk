# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class TransferSubscriptionSuccessResponseFailedSubscriptionsItem < Internal::Types::Model
      field :subscription_id, -> { String }, optional: true, nullable: false, api_name: "subscriptionId"

      field :error_message, -> { String }, optional: true, nullable: false, api_name: "errorMessage"

      field :error_code, -> { String }, optional: true, nullable: false, api_name: "errorCode"
    end
  end
end
