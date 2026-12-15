# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Subscription and product metadata.
    class CancelSurveyResponseSubscription < Internal::Types::Model
      field :subscription_id, -> { String }, optional: true, nullable: false, api_name: "subscriptionId"

      field :product, -> { DFS::Types::CancelSurveyResponseSubscriptionProduct }, optional: true, nullable: false
    end
  end
end
