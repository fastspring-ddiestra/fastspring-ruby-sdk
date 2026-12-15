# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class QueryResponseResponseSurveysItem < Internal::Types::Model
            field :id, -> { String }, optional: true, nullable: false

            field :subscription_id, -> { String }, optional: true, nullable: false, api_name: "subscriptionId"

            field :reason_id, -> { String }, optional: true, nullable: false, api_name: "reasonId"

            field :name, -> { String }, optional: true, nullable: false

            field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

            field :lang, -> { String }, optional: true, nullable: false

            field :description, -> { String }, optional: true, nullable: false

            field :feedback_text, -> { String }, optional: true, nullable: false, api_name: "feedbackText"

            field :site, -> { String }, optional: true, nullable: false

            field :product_path, -> { String }, optional: true, nullable: false, api_name: "productPath"

            field :creation_time, -> { String }, optional: true, nullable: false, api_name: "creationTime"
          end
        end
      end
    end
  end
end
