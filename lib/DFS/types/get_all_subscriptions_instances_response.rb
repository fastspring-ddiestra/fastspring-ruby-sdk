# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response schema for listing subscriptions.
    #
    # The `subscriptions` array has two possible shapes depending on whether
    # query parameters were supplied on the request:
    #
    # - **No query params** — `subscriptions` is an array of subscription
    #   ID strings. Pagination fields (`page`, `limit`, `total`) are absent.
    # - **With one or more filters** (`accountId`, `status`, `event`,
    #   `products`, `scope`, `begin`/`end`, `page`, `limit`) — each item is a
    #   full subscription object (same shape as `GetASubscriptionResponse`),
    #   and the pagination fields are populated.
    #
    # Consumers should inspect each `subscriptions[i]` element at runtime
    # and branch on whether it is a string or an object.
    class GetAllSubscriptionsInstancesResponse < Internal::Types::Model
      field :action, -> { String }, optional: true, nullable: false

      field :result, -> { String }, optional: true, nullable: false

      field :page, -> { Integer }, optional: true, nullable: false

      field :limit, -> { Integer }, optional: true, nullable: false

      field :next_page, -> { Integer }, optional: true, nullable: true, api_name: "nextPage"

      field :total, -> { Integer }, optional: true, nullable: false

      field :subscriptions, -> { Internal::Types::Array[DFS::Types::GetAllSubscriptionsInstancesResponseSubscriptionsItem] }, optional: true, nullable: false
    end
  end
end
