# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class SubscriptionHistoryResponseChangesItem < Internal::Types::Model
      field :insert_timestamp, -> { Integer }, optional: true, nullable: false, api_name: "insertTimestamp"

      field :subscription_id, -> { String }, optional: true, nullable: false, api_name: "subscriptionId"

      field :site_id, -> { String }, optional: true, nullable: false, api_name: "siteId"

      field :change_id, -> { String }, optional: true, nullable: false, api_name: "changeId"

      field :prorated, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :order_id, -> { String }, optional: true, nullable: false, api_name: "orderId"

      field :order_ref, -> { String }, optional: true, nullable: true, api_name: "orderRef"

      field :item_type, -> { String }, optional: true, nullable: false, api_name: "itemType"

      field :item_id, -> { String }, optional: true, nullable: false, api_name: "itemId"

      field :item_product_path, -> { String }, optional: true, nullable: false, api_name: "itemProductPath"

      field :item_product_display, -> { String }, optional: true, nullable: false, api_name: "itemProductDisplay"

      field :item_product_sku, -> { String }, optional: true, nullable: false, api_name: "itemProductSku"

      field :change_type, -> { String }, optional: true, nullable: false, api_name: "changeType"

      field :changed_from, -> { String }, optional: true, nullable: false, api_name: "changedFrom"

      field :changed_from_display, -> { String }, optional: true, nullable: false, api_name: "changedFromDisplay"

      field :changed_to, -> { String }, optional: true, nullable: false, api_name: "changedTo"

      field :changed_to_display, -> { String }, optional: true, nullable: false, api_name: "changedToDisplay"
    end
  end
end
