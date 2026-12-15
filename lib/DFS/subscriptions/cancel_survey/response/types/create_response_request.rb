# frozen_string_literal: true

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class CreateResponseRequest < Internal::Types::Model
            field :subscription, -> { String }, optional: false, nullable: false

            field :cancel_survey, -> { DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseRequestCancelSurvey }, optional: false, nullable: false, api_name: "cancelSurvey"
          end
        end
      end
    end
  end
end
