# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # The cancel survey the customer submitted. Empty when the subscription was canceled without a survey response.
    class CancelSurveyRecord < Internal::Types::Model
      field :reason_id, -> { String }, optional: true, nullable: false, api_name: "reasonId"

      field :name, -> { String }, optional: true, nullable: false

      field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

      field :description, -> { String }, optional: true, nullable: false

      field :feedback_text, -> { String }, optional: true, nullable: false, api_name: "feedbackText"

      field :lang, -> { String }, optional: true, nullable: false
    end
  end
end
