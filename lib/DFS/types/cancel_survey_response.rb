# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Cancel survey state of a subscription. For an active subscription the response has `reasons`
    # (the cancel reasons to display); for a subscription that was already canceled it has
    # `cancelSurvey` (the reason and feedback recorded at cancellation) instead.
    class CancelSurveyResponse < Internal::Types::Model
      field :language, -> { String }, optional: true, nullable: false

      field :site, -> { String }, optional: true, nullable: false

      field :subscription, -> { DFS::Types::CancelSurveyResponseSubscription }, optional: true, nullable: false

      field :reasons, -> { Internal::Types::Array[DFS::Types::CancelReason] }, optional: true, nullable: false

      field :cancel_survey, -> { DFS::Types::CancelSurveyRecord }, optional: true, nullable: false, api_name: "cancelSurvey"
    end
  end
end
