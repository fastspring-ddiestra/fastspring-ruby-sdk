# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Details about the error that occurred.
    class ResumeSubscriptionErrorResponseError < Internal::Types::Model
      field :subscriptions_resume, -> { String }, optional: true, nullable: false, api_name: "subscriptions.resume"
    end
  end
end
