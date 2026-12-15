# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response schema for subscription changes.
    class SubscriptionHistoryResponse < Internal::Types::Model
      field :currency, -> { String }, optional: true, nullable: false

      field :timezone, -> { String }, optional: true, nullable: false

      field :changes, -> { Internal::Types::Array[DFS::Types::SubscriptionHistoryResponseChangesItem] }, optional: true, nullable: false
    end
  end
end
