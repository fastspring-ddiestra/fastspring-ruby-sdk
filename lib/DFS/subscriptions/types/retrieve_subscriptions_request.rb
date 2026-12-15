# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class RetrieveSubscriptionsRequest < Internal::Types::Model
        field :subscription_id, -> { String }, optional: false, nullable: false

        field :account_id, -> { String }, optional: true, nullable: false, api_name: "accountId"

        field :begin_, -> { String }, optional: true, nullable: false, api_name: "begin"

        field :end_, -> { String }, optional: true, nullable: false, api_name: "end"

        field :event, -> { DFS::Subscriptions::Types::RetrieveSubscriptionsRequestEvent }, optional: true, nullable: false

        field :products, -> { String }, optional: true, nullable: false

        field :scope, -> { DFS::Subscriptions::Types::RetrieveSubscriptionsRequestScope }, optional: true, nullable: false

        field :status, -> { DFS::Subscriptions::Types::RetrieveSubscriptionsRequestStatus }, optional: true, nullable: false
      end
    end
  end
end
