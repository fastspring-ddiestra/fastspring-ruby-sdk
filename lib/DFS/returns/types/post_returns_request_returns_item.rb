# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Returns
    module Types
      class PostReturnsRequestReturnsItem < Internal::Types::Model
        field :order, -> { String }, optional: false, nullable: false

        field :reason, -> { DFS::Returns::Types::PostReturnsRequestReturnsItemReason }, optional: true, nullable: false

        field :note, -> { String }, optional: true, nullable: false

        field :notification, -> { DFS::Returns::Types::PostReturnsRequestReturnsItemNotification }, optional: true, nullable: false

        field :refund_type, -> { DFS::Returns::Types::PostReturnsRequestReturnsItemRefundType }, optional: true, nullable: false, api_name: "refundType"

        field :items, -> { Internal::Types::Array[DFS::Returns::Types::PostReturnsRequestReturnsItemItemsItem] }, optional: true, nullable: false
      end
    end
  end
end
