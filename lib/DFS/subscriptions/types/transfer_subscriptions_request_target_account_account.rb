# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      class TransferSubscriptionsRequestTargetAccountAccount < Internal::Types::Model
        field :first_name, -> { String }, optional: true, nullable: false, api_name: "firstName"

        field :last_name, -> { String }, optional: true, nullable: false, api_name: "lastName"

        field :company, -> { String }, optional: true, nullable: false

        field :phone, -> { String }, optional: true, nullable: false

        field :language, -> { String }, optional: true, nullable: false

        field :address, -> { DFS::Subscriptions::Types::TransferSubscriptionsRequestTargetAccountAccountAddress }, optional: false, nullable: false
      end
    end
  end
end
