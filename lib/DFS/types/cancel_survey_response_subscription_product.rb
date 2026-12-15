# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    class CancelSurveyResponseSubscriptionProduct < Internal::Types::Model
      field :path, -> { String }, optional: true, nullable: false

      field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"
    end
  end
end
