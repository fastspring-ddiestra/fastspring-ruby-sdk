# frozen_string_literal: true

module DFS
  module Subscriptions
    module Types
      class ListSubscriptionsRequest < Internal::Types::Model
        field :account_id, -> { String }, optional: true, nullable: false, api_name: "accountId"

        field :begin_, -> { String }, optional: true, nullable: false, api_name: "begin"

        field :end_, -> { String }, optional: true, nullable: false, api_name: "end"

        field :event, -> { DFS::Subscriptions::Types::ListSubscriptionsRequestEvent }, optional: true, nullable: false

        field :products, -> { String }, optional: true, nullable: false

        field :scope, -> { DFS::Subscriptions::Types::ListSubscriptionsRequestScope }, optional: true, nullable: false

        field :status, -> { DFS::Subscriptions::Types::ListSubscriptionsRequestStatus }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false

        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
