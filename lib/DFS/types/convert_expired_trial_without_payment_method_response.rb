# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Response schema for reactivating a trial subscription.
    class ConvertExpiredTrialWithoutPaymentMethodResponse < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: false

      field :currency, -> { String }, optional: true, nullable: false

      field :expires, -> { Integer }, optional: true, nullable: false

      field :order, -> { String }, optional: true, nullable: true

      field :account, -> { String }, optional: true, nullable: false

      field :subtotal, -> { Float }, optional: true, nullable: false

      field :items, -> { Internal::Types::Array[DFS::Types::ConvertExpiredTrialWithoutPaymentMethodResponseItemsItem] }, optional: true, nullable: false
    end
  end
end
