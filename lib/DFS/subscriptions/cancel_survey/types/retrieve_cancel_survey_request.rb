# frozen_string_literal: true

module DFS
  module Subscriptions
    module CancelSurvey
      module Types
        class RetrieveCancelSurveyRequest < Internal::Types::Model
          field :subscription_id, -> { String }, optional: false, nullable: false, api_name: "subscriptionId"

          field :lang, -> { DFS::Subscriptions::CancelSurvey::Types::RetrieveCancelSurveyRequestLang }, optional: true, nullable: false
        end
      end
    end
  end
end
