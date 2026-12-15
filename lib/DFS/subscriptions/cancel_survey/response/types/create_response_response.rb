# frozen_string_literal: true

require_relative "../../../../../DFS"

module DFS
  module Subscriptions
    module CancelSurvey
      module Response
        module Types
          class CreateResponseResponse < Internal::Types::Model
            field :id, -> { String }, optional: true, nullable: false

            field :reason_id, -> { String }, optional: true, nullable: false, api_name: "reasonId"

            field :name, -> { String }, optional: true, nullable: false

            field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

            field :description, -> { String }, optional: true, nullable: false

            field :feedback_text, -> { String }, optional: true, nullable: false, api_name: "feedbackText"

            field :lang, -> { String }, optional: true, nullable: false
          end
        end
      end
    end
  end
end
