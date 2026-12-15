# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # The criteria used to group subscriptions (currency, interval, etc).
    class GroupingCriteria < Internal::Types::Model
      field :interval, -> { Internal::Types::Array[DFS::Types::GroupingCriteriaIntervalItem] }, optional: true, nullable: false

      field :currency, -> { Internal::Types::Array[String] }, optional: true, nullable: false

      field :payment_methods, -> { Internal::Types::Array[DFS::Types::GroupingCriteriaPaymentMethodsItem] }, optional: true, nullable: false, api_name: "paymentMethods"
    end
  end
end
