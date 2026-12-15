# frozen_string_literal: true

require_relative "../../DFS"

module DFS
  module Types
    # Metadata for cancel reasons displayed in the survey.
    class CancelReason < Internal::Types::Model
      field :id, -> { DFS::Types::CancelReasonID }, optional: true, nullable: false

      field :name, -> { DFS::Types::CancelReasonName }, optional: true, nullable: false

      field :display_name, -> { String }, optional: true, nullable: false, api_name: "displayName"

      field :enabled, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :description, -> { String }, optional: true, nullable: false
    end
  end
end
