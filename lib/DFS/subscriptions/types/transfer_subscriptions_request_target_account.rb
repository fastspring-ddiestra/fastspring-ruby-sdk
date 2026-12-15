# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      class TransferSubscriptionsRequestTargetAccount < Internal::Types::Model
        field :email, -> { String }, optional: false, nullable: false

        field :account, -> { DFS::Subscriptions::Types::TransferSubscriptionsRequestTargetAccountAccount }, optional: false, nullable: false
      end
    end
  end
end
