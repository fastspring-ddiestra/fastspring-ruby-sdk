# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class TransferSubscriptionSuccessResponse < Internal::Types::Model
      field :status, -> { String }, optional: true, nullable: false

      field :site_id, -> { String }, optional: true, nullable: false, api_name: "siteId"

      field :source_account_id, -> { String }, optional: true, nullable: false, api_name: "sourceAccountId"

      field :target_account_id, -> { String }, optional: true, nullable: false, api_name: "targetAccountId"

      field :transferred_subscriptions, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "transferredSubscriptions"

      field :failed_subscriptions, -> { Internal::Types::Array[DFS::Types::TransferSubscriptionSuccessResponseFailedSubscriptionsItem] }, optional: true, nullable: false, api_name: "failedSubscriptions"

      field :remaining_subscriptions, -> { Internal::Types::Array[String] }, optional: true, nullable: false, api_name: "remainingSubscriptions"
    end
  end
end
