# frozen_string_literal: true

require_relative "../../../DFS"

module DFS
  module Subscriptions
    module Types
      class TransferSubscriptionsRequestTargetAccountAccountAddress < Internal::Types::Model
        field :line1, -> { String }, optional: true, nullable: false

        field :city, -> { String }, optional: true, nullable: false

        field :region, -> { String }, optional: true, nullable: false

        field :country, -> { String }, optional: true, nullable: false

        field :postal_code, -> { String }, optional: true, nullable: false, api_name: "postalCode"
      end
    end
  end
end
