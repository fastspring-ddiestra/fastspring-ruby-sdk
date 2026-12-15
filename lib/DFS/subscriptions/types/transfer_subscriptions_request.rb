# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class TransferSubscriptionsRequest < Internal::Types::Model
        field :initiated_by, -> { String }, optional: false, nullable: false, api_name: "initiatedBy"

        field :source_account_id, -> { String }, optional: false, nullable: false, api_name: "sourceAccountId"

        field :target_account, -> { DFS::Subscriptions::Types::TransferSubscriptionsRequestTargetAccount }, optional: false, nullable: false, api_name: "targetAccount"

        field :subscriptions, -> { Internal::Types::Array[String] }, optional: false, nullable: false
      end
    end
  end
end
