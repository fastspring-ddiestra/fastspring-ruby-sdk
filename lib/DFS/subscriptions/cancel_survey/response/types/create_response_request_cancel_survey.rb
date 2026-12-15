# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class CreateResponseRequestCancelSurvey < Internal::Types::Model
            field :reason_id, -> { DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseRequestCancelSurveyReasonID }, optional: false, nullable: false, api_name: "reasonId"

            field :reason_name, -> { DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseRequestCancelSurveyReasonName }, optional: true, nullable: false, api_name: "reasonName"

            field :feedback_text, -> { String }, optional: true, nullable: false, api_name: "feedbackText"

            field :lang, -> { DFS::Subscriptions::CancelSurvey::Response::Types::CreateResponseRequestCancelSurveyLang }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
