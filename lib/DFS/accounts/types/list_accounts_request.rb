# frozen_string_literal: true

module DFS
  module Accounts
    module Types
      class ListAccountsRequest < Internal::Types::Model
        field :email, -> { String }, optional: true, nullable: false

        field :custom, -> { String }, optional: true, nullable: false

        field :global, -> { String }, optional: true, nullable: false

        field :order_id, -> { String }, optional: true, nullable: false, api_name: "orderId"

        field :order_reference, -> { String }, optional: true, nullable: false, api_name: "orderReference"

        field :subscription_id, -> { String }, optional: true, nullable: false, api_name: "subscriptionId"

        field :products, -> { String }, optional: true, nullable: false

        field :subscriptions, -> { DFS::Accounts::Types::ListAccountsRequestSubscriptions }, optional: true, nullable: false

        field :refunds, -> { String }, optional: true, nullable: false

        field :limit, -> { Float }, optional: true, nullable: false

        field :page, -> { Float }, optional: true, nullable: false
      end
    end
  end
end
