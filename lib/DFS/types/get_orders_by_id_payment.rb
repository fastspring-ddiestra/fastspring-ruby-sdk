# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the transaction's payment method.
    class GetOrdersByIDPayment < Internal::Types::Model
      field :type, -> { String }, optional: true, nullable: false

      field :creditcard, -> { String }, optional: true, nullable: false

      field :card_ending, -> { String }, optional: true, nullable: false, api_name: "cardEnding"

      field :bank, -> { String }, optional: true, nullable: false
    end
  end
end
